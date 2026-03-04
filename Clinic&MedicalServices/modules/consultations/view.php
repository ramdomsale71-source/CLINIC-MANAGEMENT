<?php
/**
 * Module 2: View Consultation Details
 * Doctor can add diagnosis here
 */

session_start();
require_once '../../config/database.php';
require_once '../../config/constants.php';
require_once '../../includes/functions.php';

checkRoleAccess([ROLE_NURSE, ROLE_DOCTOR]);

// Get user info
$userName = $_SESSION['full_name'] ?? $_SESSION['username'] ?? 'User';
$userRole = $_SESSION['role'] ?? 'Guest';

$id = isset($_GET['id']) ? (int)$_GET['id'] : 0;

if ($id === 0) {
    die('Invalid consultation ID');
}

try {
    $stmt = $pdo->prepare('
        SELECT c.*, m.full_name as student_name, 
               u1.full_name as created_by_name, u2.full_name as reviewed_by_name
        FROM consultations c
        LEFT JOIN medical_records m ON c.student_id = m.student_id
        LEFT JOIN users u1 ON c.created_by = u1.id
        LEFT JOIN users u2 ON c.reviewed_by = u2.id
        WHERE c.id = ?
    ');
    $stmt->execute([$id]);
    $consultation = $stmt->fetch();
    
    if (!$consultation) {
        die('Consultation not found');
    }
} catch (PDOException $e) {
    die('Database error: ' . $e->getMessage());
}

$error = '';
$success = false;

// Handle both diagnosis (doctor) and consultation updates (nurse)
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Doctor adding diagnosis
    if (isset($_POST['diagnosis']) && hasRole(ROLE_DOCTOR)) {
        $diagnosis = sanitize($_POST['diagnosis'] ?? '');
        
        if (!empty($diagnosis)) {
            try {
                $stmt = $pdo->prepare('
                    UPDATE consultations 
                    SET diagnosis = ?, reviewed_by = ?, updated_at = NOW()
                    WHERE id = ?
                ');
                $stmt->execute([$diagnosis, $_SESSION['user_id'], $id]);
                
                logActivity($_SESSION['user_id'], 'ADD_DIAGNOSIS', 'Added diagnosis for consultation: ' . $id, $pdo);
                $success = 'Diagnosis added successfully';
            } catch (PDOException $e) {
                $error = 'Database error: ' . $e->getMessage();
            }
        }
    }
    // Nurse editing consultation details
    elseif (isset($_POST['action']) && $_POST['action'] === 'update' && hasRole(ROLE_NURSE)) {
        $reason = sanitize($_POST['reason'] ?? '');
        $treatment = sanitize($_POST['treatment'] ?? '');
        $notes = sanitize($_POST['notes'] ?? '');
        $bpSystolic = isset($_POST['bp_systolic']) ? (int)$_POST['bp_systolic'] : 0;
        $bpDiastolic = isset($_POST['bp_diastolic']) ? (int)$_POST['bp_diastolic'] : 0;
        $temperature = isset($_POST['temperature']) ? (float)$_POST['temperature'] : 0;
        $pulse = isset($_POST['pulse']) ? (int)$_POST['pulse'] : 0;
        
        if (!$reason) {
            $error = 'Reason is required';
        } else {
            try {
                $stmt = $pdo->prepare('
                    UPDATE consultations 
                    SET reason = ?, bp_systolic = ?, bp_diastolic = ?, temperature = ?, pulse = ?, 
                        treatment = ?, notes = ?, updated_at = NOW()
                    WHERE id = ?
                ');
                $result = $stmt->execute([
                    $reason, $bpSystolic, $bpDiastolic, $temperature, $pulse,
                    $treatment, $notes, $id
                ]);
                
                if ($result) {
                    logActivity($_SESSION['user_id'], 'UPDATE_CONSULTATION', 'Updated consultation for student ID: ' . $consultation['student_id'], $pdo);
                    $success = 'Consultation updated successfully';
                }
            } catch (PDOException $e) {
                $error = 'Database error: ' . $e->getMessage();
            }
        }
    }
    
    // Refresh consultation data
    if ($success) {
        $stmt = $pdo->prepare('
            SELECT c.*, m.full_name as student_name, 
                   u1.full_name as created_by_name, u2.full_name as reviewed_by_name
            FROM consultations c
            LEFT JOIN medical_records m ON c.student_id = m.student_id
            LEFT JOIN users u1 ON c.created_by = u1.id
            LEFT JOIN users u2 ON c.reviewed_by = u2.id
            WHERE c.id = ?
        ');
        $stmt->execute([$id]);
        $consultation = $stmt->fetch();
    }
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>View Consultation - Clinic System</title>
    
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    
    <!-- Modern CSS -->
    <link rel="stylesheet" href="../../assets/css/modern-template.css">
    <link rel="stylesheet" href="../../assets/css/style-modern.css">
    
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #f5f6fa;
            color: #333;
        }
        
        .navbar {
            background: linear-gradient(135deg, rgba(21, 128, 61, 0.95) 0%, rgba(22, 101, 52, 0.95) 100%);
            backdrop-filter: blur(10px);
            padding: 15px 30px;
            color: white;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 8px 32px rgba(22, 163, 74, 0.3);
            position: sticky;
            top: 0;
            z-index: 101;
            min-height: 70px;
        }
        
        .navbar-brand {
            font-size: 22px;
            font-weight: 700;
        }
        
        .navbar-right {
            display: flex;
            gap: 20px;
            align-items: center;
        }
        
        .dashboard-link {
            color: white;
            text-decoration: none;
            font-size: 14px;
            display: flex;
            align-items: center;
            gap: 6px;
            transition: all 0.3s ease;
            padding: 6px 12px;
            border-radius: 5px;
        }
        
        .dashboard-link:hover {
            background: rgba(255, 255, 255, 0.2);
        }
        
        .help-link {
            color: white;
            text-decoration: none;
            font-size: 14px;
            display: flex;
            align-items: center;
            gap: 6px;
            transition: all 0.3s ease;
            padding: 6px 12px;
            border-radius: 5px;
        }
        
        .help-link:hover {
            background: rgba(255, 255, 255, 0.2);
        }
        
        .user-info {
            position: relative;
        }
        
        .user-dropdown-btn {
            background: none;
            color: white;
            border: none;
            padding: 0;
            cursor: pointer;
            text-decoration: none;
            transition: all 0.3s ease;
            font-size: 14px;
            white-space: nowrap;
            display: flex;
            align-items: center;
            gap: 8px;
        }
        
        .user-dropdown-btn:hover {
            color: rgba(255, 255, 255, 0.8);
        }
        
        .user-badge {
            background: rgba(255, 255, 255, 0.3);
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
        }
        
        .user-dropdown-menu {
            position: absolute;
            top: 100%;
            right: 0;
            background: white;
            border: 1px solid #ddd;
            border-radius: 5px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
            min-width: 180px;
            margin-top: 5px;
            display: none;
            z-index: 1000;
        }
        
        .user-dropdown-menu.open {
            display: block;
        }
        
        .user-dropdown-menu a {
            display: block;
            padding: 12px 16px;
            color: #333;
            text-decoration: none;
            border-bottom: 1px solid #eee;
            transition: all 0.3s ease;
        }
        
        .user-dropdown-menu a:last-child {
            border-bottom: none;
        }
        
        .user-dropdown-menu a:hover {
            background: #f5f5f5;
            color: #16a34a;
        }
        
        .logout-btn {
            background: rgba(255, 255, 255, 0.2);
            color: white;
            border: 1px solid rgba(255, 255, 255, 0.5);
            padding: 8px 16px;
            border-radius: 5px;
            cursor: pointer;
            text-decoration: none;
            font-weight: 600;
        }
        
        .container {
            max-width: 1000px;
            margin: 0 auto;
            padding: 30px 20px;
        }
        
        .page-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
        }
        
        .page-title {
            font-size: 28px;
            font-weight: 700;
        }
        
        .btn-back,
        .btn-print {
            padding: 10px 20px;
            background: #eee;
            color: #333;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            text-decoration: none;
            font-weight: 600;
        }
        
        .btn-print {
            background: #2E6F40;
            color: white;
        }
        
        .message-alert {
            padding: 15px;
            border-radius: 5px;
            margin-bottom: 20px;
        }
        
        .message-alert.success {
            background: #d4edda;
            color: #155724;
        }
        
        .message-alert.error {
            background: #f8d7da;
            color: #721c24;
        }
        
        .info-card {
            background: white;
            padding: 25px;
            border-radius: 8px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.08);
            margin-bottom: 20px;
        }
        
        .card-title {
            font-size: 18px;
            font-weight: 600;
            margin-bottom: 20px;
            padding-bottom: 10px;
            border-bottom: 2px solid #2E6F40;
        }
        
        .info-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
        }
        
        .info-item {
            padding-bottom: 15px;
        }
        
        .info-label {
            font-weight: 600;
            color: #666;
            font-size: 12px;
            text-transform: uppercase;
            margin-bottom: 5px;
        }
        
        .info-value {
            font-size: 16px;
            color: #333;
        }
        
        .form-group {
            margin-bottom: 15px;
        }
        
        .form-group label {
            display: block;
            margin-bottom: 8px;
            font-weight: 600;
        }
        
        .form-group textarea {
            width: 100%;
            padding: 12px;
            border: 1px solid #ddd;
            border-radius: 5px;
            font-size: 14px;
            font-family: inherit;
            resize: vertical;
            min-height: 100px;
        }
        
        .form-actions {
            display: flex;
            gap: 10px;
            justify-content: flex-end;
            margin-top: 20px;
        }
        
        .btn-submit,
        .btn-cancel {
            padding: 10px 20px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-weight: 600;
        }
        
        .btn-submit {
            background: #2E6F40;
            color: white;
        }
        
        .btn-cancel {
            background: #eee;
            color: #333;
        }

        .edit-toggle-btn {
            background: #ffc107;
            color: #333;
            padding: 10px 20px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-weight: 600;
        }

        .edit-toggle-btn:hover {
            background: #ffb300;
        }

        .form-group input,
        .form-group textarea {
            width: 100%;
            padding: 12px;
            border: 1px solid #ddd;
            border-radius: 5px;
            font-size: 14px;
            font-family: inherit;
        }
    </style>
    <script>
        function toggleUserDropdown(event) {
            event.preventDefault();
            const button = event.target.closest('.user-dropdown-btn');
            const menu = document.getElementById('userDropdown');
            const isOpen = menu.classList.contains('open');
            
            if (isOpen) {
                menu.classList.remove('open');
                button.classList.remove('open');
            } else {
                menu.classList.add('open');
                button.classList.add('open');
            }
        }
        
        document.addEventListener('click', function(event) {
            const userInfo = document.querySelector('.user-info');
            if (!userInfo.contains(event.target)) {
                document.getElementById('userDropdown').classList.remove('open');
                document.querySelector('.user-dropdown-btn').classList.remove('open');
            }
        });
    </script>
</head>
<body>
    <nav class="navbar">
        <div class="navbar-brand"><i class="fas fa-stethoscope"></i> Consultation Details</div>
        <div class="navbar-right">
            <a href="../../dashboard.php" class="dashboard-link" title="Dashboard"><i class="fas fa-home"></i> Dashboard</a>
            <a href="#" class="help-link" title="Help & Support"><i class="fas fa-question-circle"></i> Help</a>
            <div class="user-info">
                <button class="user-dropdown-btn" onclick="toggleUserDropdown(event)">
                    <span><?php echo htmlspecialchars($userName); ?></span>
                    <span class="user-badge"><?php echo htmlspecialchars($userRole); ?></span>
                    <i class="fas fa-chevron-down"></i>
                </button>
                <div class="user-dropdown-menu" id="userDropdown">
                    <a href="../../auth/logout.php"><i class="fas fa-sign-out-alt"></i> Logout</a>
                </div>
            </div>
        </div>
    </nav>
    
    <div style="padding: 15px 30px; border-bottom: 1px solid #e0e0e0; background: #f9fafb;">
        <a href="../../dashboard.php" style="color: #2E6F40; text-decoration: none; font-weight: 600;">← Back to Main Dashboard</a>
    </div>
    
    <div class="container">
        <div class="page-header">
            <h1 class="page-title"><i class="fas fa-stethoscope"></i> <?php echo htmlspecialchars($consultation['student_name']); ?></h1>
            <button onclick="printConsultationDocument()" class="btn-print"><i class="fas fa-print"></i> Print</button>
        </div>
        
        <?php if ($error): ?>
            <div class="message-alert error"><?php echo htmlspecialchars($error); ?></div>
        <?php endif; ?>
        
        <?php if ($success): ?>
            <div class="message-alert success"><?php echo htmlspecialchars($success); ?></div>
        <?php endif; ?>
        
        <!-- Visit Information -->
        <div class="info-card">
            <div class="card-title">Visit Information</div>
            <div class="info-grid">
                <div class="info-item">
                    <div class="info-label">Visit Date & Time</div>
                    <div class="info-value"><?php echo formatDateTime($consultation['visit_date']); ?></div>
                </div>
                <div class="info-item">
                    <div class="info-label">Student ID</div>
                    <div class="info-value"><?php echo htmlspecialchars($consultation['student_id']); ?></div>
                </div>
                <div class="info-item">
                    <div class="info-label">Recorded By</div>
                    <div class="info-value"><?php echo htmlspecialchars($consultation['created_by_name'] ?? 'Unknown'); ?></div>
                </div>
            </div>
            <div class="info-item" style="margin-top: 20px;">
                <div class="info-label">Reason for Visit</div>
                <div class="info-value" style="padding: 15px; background: #f9f9f9; border-radius: 5px; white-space: pre-wrap;">
                    <?php echo htmlspecialchars($consultation['reason']); ?>
                </div>
            </div>
        </div>
        
        <!-- Vital Signs -->
        <div class="info-card">
            <div class="card-title">Vital Signs</div>
            <div class="info-grid">
                <div class="info-item">
                    <div class="info-label">Blood Pressure</div>
                    <div class="info-value">
                        <?php 
                        if ($consultation['bp_systolic'] && $consultation['bp_diastolic']) {
                            echo $consultation['bp_systolic'] . '/' . $consultation['bp_diastolic'] . ' mmHg';
                        } else {
                            echo '<em style="color: #999;">Not recorded</em>';
                        }
                        ?>
                    </div>
                </div>
                <div class="info-item">
                    <div class="info-label">Temperature</div>
                    <div class="info-value">
                        <?php echo $consultation['temperature'] ? $consultation['temperature'] . '°C' : '<em style="color: #999;">Not recorded</em>'; ?>
                    </div>
                </div>
                <div class="info-item">
                    <div class="info-label">Pulse</div>
                    <div class="info-value">
                        <?php echo $consultation['pulse'] ? $consultation['pulse'] . ' bpm' : '<em style="color: #999;">Not recorded</em>'; ?>
                    </div>
                </div>
            </div>
        </div>
        
        <!-- Treatment -->
        <div class="info-card">
            <div class="card-title">Treatment Information</div>
            <div class="info-item" style="margin-bottom: 20px;">
                <div class="info-label">Treatment Provided</div>
                <div class="info-value" style="padding: 15px; background: #f9f9f9; border-radius: 5px; white-space: pre-wrap;">
                    <?php echo $consultation['treatment'] ? htmlspecialchars($consultation['treatment']) : '<em style="color: #999;">Not recorded</em>'; ?>
                </div>
            </div>
            <div class="info-item">
                <div class="info-label">Additional Notes</div>
                <div class="info-value" style="padding: 15px; background: #f9f9f9; border-radius: 5px; white-space: pre-wrap;">
                    <?php echo $consultation['notes'] ? htmlspecialchars($consultation['notes']) : '<em style="color: #999;">None</em>'; ?>
                </div>
            </div>
        </div>
        
        <!-- Diagnosis Section -->
        <div class="info-card">
            <div class="card-title">Diagnosis</div>
            
            <?php if ($consultation['diagnosis']): ?>
                <div class="info-item" style="margin-bottom: 20px;">
                    <div class="info-label">Diagnosis</div>
                    <div class="info-value" style="padding: 15px; background: #e8f4f8; border-radius: 5px; border-left: 4px solid #2E6F40; white-space: pre-wrap;">
                        <?php echo htmlspecialchars($consultation['diagnosis']); ?>
                    </div>
                </div>
                <div class="info-item">
                    <div class="info-label">Reviewed By</div>
                    <div class="info-value"><?php echo htmlspecialchars($consultation['reviewed_by_name'] ?? 'Unknown'); ?></div>
                </div>
            <?php endif; ?>
            
            <?php if (hasRole(ROLE_DOCTOR) && !$consultation['diagnosis']): ?>
                <form method="POST">
                    <div class="form-group">
                        <label for="diagnosis">Add Diagnosis *</label>
                        <textarea id="diagnosis" name="diagnosis" required placeholder="Enter diagnosis details..."></textarea>
                    </div>
                    <div class="form-actions">
                        <a href="index.php" class="btn-cancel">Back</a>
                        <button type="submit" class="btn-submit"><i class="fas fa-check-circle"></i> Save Diagnosis</button>
                    </div>
                </form>
            <?php endif; ?>
        </div>
    </div>

    <script>
        function printConsultationDocument() {
            // Gather consultation data from page
            const consultationData = {
                id: '<?php echo $consultation['id']; ?>',
                studentName: '<?php echo addslashes($consultation['student_name']); ?>',
                studentId: '<?php echo addslashes($consultation['student_id']); ?>',
                visitDate: '<?php echo formatDateTime($consultation['visit_date']); ?>',
                recordedBy: '<?php echo addslashes($consultation['created_by_name'] ?? 'Unknown'); ?>',
                reason: document.querySelector('[style*="pre-wrap"]')?.textContent || '<?php echo addslashes($consultation['reason']); ?>',
                bloodPressure: '<?php echo ($consultation['bp_systolic'] && $consultation['bp_diastolic']) ? $consultation['bp_systolic'] . '/' . $consultation['bp_diastolic'] . ' mmHg' : 'Not recorded'; ?>',
                temperature: '<?php echo $consultation['temperature'] ? $consultation['temperature'] . '°C' : 'Not recorded'; ?>',
                pulse: '<?php echo $consultation['pulse'] ? $consultation['pulse'] . ' bpm' : 'Not recorded'; ?>',
                treatment: '<?php echo addslashes($consultation['treatment'] ?? 'Not recorded'); ?>',
                notes: '<?php echo addslashes($consultation['notes'] ?? 'None'); ?>',
                diagnosis: '<?php echo addslashes($consultation['diagnosis'] ?? ''); ?>',
                reviewedBy: '<?php echo addslashes($consultation['reviewed_by_name'] ?? ''); ?>'
            };
            
            // Store in localStorage
            localStorage.setItem('consultationData', JSON.stringify(consultationData));
            
            // Open template
            window.open('consultation_document_template.html', 'ConsultationDocument', 'height=900,width=1000');
        }
    </script>
</body>
</html>

