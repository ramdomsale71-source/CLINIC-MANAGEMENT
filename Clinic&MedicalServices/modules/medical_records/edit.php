<?php
/**
 * Module 1: Edit Medical Record
 * Only accessible by Nurse role (creator can edit)
 */

session_start();
require_once '../../config/database.php';
require_once '../../config/constants.php';
require_once '../../includes/functions.php';

// Check authentication and role
checkRoleAccess(ROLE_NURSE);

// Get user info
$userName = $_SESSION['full_name'] ?? $_SESSION['username'] ?? 'User';
$userRole = $_SESSION['role'] ?? 'Guest';

// Get record ID
$id = isset($_GET['id']) ? (int)$_GET['id'] : 0;

if ($id === 0) {
    die('Invalid record ID');
}

// Fetch record
try {
    $stmt = $pdo->prepare('SELECT * FROM medical_records WHERE id = ?');
    $stmt->execute([$id]);
    $record = $stmt->fetch();
    
    if (!$record) {
        die('Record not found');
    }
} catch (PDOException $e) {
    die('Database error: ' . $e->getMessage());
}

$error = '';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Validate and sanitize input
    $fullName = sanitize($_POST['full_name'] ?? '');
    $courseGrade = sanitize($_POST['course_grade'] ?? '');
    $section = sanitize($_POST['section'] ?? '');
    $dob = sanitize($_POST['date_of_birth'] ?? '');
    $age = isset($_POST['age']) ? (int)$_POST['age'] : null;
    $sex = sanitize($_POST['sex'] ?? '');
    $bloodType = sanitize($_POST['blood_type'] ?? '');
    $allergies = sanitize($_POST['allergies'] ?? '');
    $medicalHistory = sanitize($_POST['medical_history'] ?? '');
    $vaccinationRecord = sanitize($_POST['vaccination_record'] ?? '');
    $emergencyContact = sanitize($_POST['emergency_contact'] ?? '');
    $emergencyPhone = sanitize($_POST['emergency_phone'] ?? '');
    $status = sanitize($_POST['status'] ?? '');
    
    // Validation
    if (empty($fullName) || empty($courseGrade)) {
        $error = 'Full Name and Course/Grade are required';
    } else {
        try {
            $stmt = $pdo->prepare("
                UPDATE medical_records SET
                    full_name = ?, course_grade = ?, section = ?, 
                    date_of_birth = ?, age = ?, sex = ?, blood_type = ?, allergies = ?,
                    medical_history = ?, vaccination_record = ?,
                    emergency_contact = ?, emergency_phone = ?,
                    status = ?, updated_at = NOW()
                WHERE id = ?
            ");
            
            $result = $stmt->execute([
                $fullName, $courseGrade, $section,
                $dob ?: null, $age, $sex, $bloodType, $allergies,
                $medicalHistory, $vaccinationRecord,
                $emergencyContact, $emergencyPhone,
                $status, $id
            ]);
            
            if ($result) {
                logActivity($_SESSION['user_id'], 'UPDATE_MEDICAL_RECORD', 'Updated medical record for student: ' . $record['student_id'], $pdo);
                redirectWithMessage('view.php?id=' . $id, 'Medical record updated successfully', 'success');
            } else {
                $error = 'Failed to update medical record';
            }
        } catch (PDOException $e) {
            $error = 'Database error: ' . $e->getMessage();
            error_log($e->getMessage());
        }
    }
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Medical Record - Clinic System</title>
    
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
            max-width: 900px;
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
        
        .form-container {
            background: white;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.08);
        }
        
        .message-alert {
            padding: 15px;
            border-radius: 5px;
            margin-bottom: 20px;
        }
        
        .message-alert.error {
            background: #f8d7da;
            color: #721c24;
        }
        
        .form-section {
            margin-bottom: 30px;
        }
        
        .section-title {
            font-size: 18px;
            font-weight: 600;
            margin-bottom: 20px;
            padding-bottom: 10px;
            border-bottom: 2px solid #2E6F40;
        }
        
        .form-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
        }
        
        .form-group {
            display: flex;
            flex-direction: column;
        }
        
        .form-group label {
            margin-bottom: 8px;
            font-weight: 600;
            color: #333;
        }
        
        .form-group input,
        .form-group textarea,
        .form-group select {
            padding: 12px;
            border: 1px solid #ddd;
            border-radius: 5px;
            font-size: 14px;
            font-family: inherit;
        }
        
        .form-group input:focus,
        .form-group textarea:focus,
        .form-group select:focus {
            outline: none;
            border-color: #2E6F40;
            box-shadow: 0 0 5px rgba(102, 126, 234, 0.3);
        }
        
        .form-group.full-width {
            grid-column: 1 / -1;
        }
        
        .form-group textarea {
            resize: vertical;
            min-height: 100px;
        }
        
        .form-actions {
            display: flex;
            gap: 15px;
            justify-content: flex-end;
            margin-top: 30px;
        }
        
        .btn-submit,
        .btn-cancel {
            padding: 12px 30px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            text-decoration: none;
            font-weight: 600;
            transition: all 0.3s ease;
        }
        
        .btn-submit {
            background: linear-gradient(135deg, #2E6F40 0%, #253D2C 100%);
            color: white;
        }
        
        .btn-submit:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(102, 126, 234, 0.4);
        }
        
        .btn-cancel {
            background: #eee;
            color: #333;
        }
        
        .btn-cancel:hover {
            background: #ddd;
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
    <!-- Navigation -->
    <nav class="navbar">
        <div class="navbar-brand"><i class="fas fa-hospital-alt"></i> Edit Medical Record</div>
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
    
    <!-- Main Content -->
    <div class="container">
        <div class="page-header">
            <h1 class="page-title"><i class="fas fa-pencil-alt"></i> Edit Medical Record</h1>
        </div>
        
        <div class="form-container">
            <?php if ($error): ?>
                <div class="message-alert error">
                    <?php echo htmlspecialchars($error); ?>
                </div>
            <?php endif; ?>
            
            <form method="POST" id="editForm">
                <!-- Student Information -->
                <div class="form-section">
                    <div class="section-title">Student Information</div>
                    <div class="form-grid">
                        <div class="form-group">
                            <label for="full_name">Full Name *</label>
                            <input type="text" id="full_name" name="full_name" required 
                                   value="<?php echo htmlspecialchars($record['full_name']); ?>">
                        </div>
                        <div class="form-group">
                            <label for="course_grade">Course/Grade *</label>
                            <input type="text" id="course_grade" name="course_grade" required 
                                   value="<?php echo htmlspecialchars($record['course_grade']); ?>">
                        </div>
                        <div class="form-group">
                            <label for="section">Section</label>
                            <input type="text" id="section" name="section" 
                                   value="<?php echo htmlspecialchars($record['section'] ?? ''); ?>">
                        </div>
                        <div class="form-group">
                            <label for="date_of_birth">Date of Birth</label>
                            <input type="date" id="date_of_birth" name="date_of_birth" 
                                   value="<?php echo htmlspecialchars($record['date_of_birth'] ?? ''); ?>">
                        </div>
                        <div class="form-group">
                            <label for="age">Age</label>
                            <input type="number" id="age" name="age" min="1" max="150"
                                   value="<?php echo htmlspecialchars($record['age'] ?? ''); ?>"
                                   placeholder="Age in years">
                        </div>
                        <div class="form-group">
                            <label for="sex">Sex/Gender</label>
                            <select id="sex" name="sex">
                                <option value="">Select Gender</option>
                                <option value="Male" <?php echo $record['sex'] === 'Male' ? 'selected' : ''; ?>>Male</option>
                                <option value="Female" <?php echo $record['sex'] === 'Female' ? 'selected' : ''; ?>>Female</option>
                                <option value="Other" <?php echo $record['sex'] === 'Other' ? 'selected' : ''; ?>>Other</option>
                            </select>
                        </div>
                        <div class="form-group">
                            <label for="blood_type">Blood Type</label>
                            <select id="blood_type" name="blood_type">
                                <option value="">Select Blood Type</option>
                                <option value="O+" <?php echo $record['blood_type'] === 'O+' ? 'selected' : ''; ?>>O+</option>
                                <option value="O-" <?php echo $record['blood_type'] === 'O-' ? 'selected' : ''; ?>>O-</option>
                                <option value="A+" <?php echo $record['blood_type'] === 'A+' ? 'selected' : ''; ?>>A+</option>
                                <option value="A-" <?php echo $record['blood_type'] === 'A-' ? 'selected' : ''; ?>>A-</option>
                                <option value="B+" <?php echo $record['blood_type'] === 'B+' ? 'selected' : ''; ?>>B+</option>
                                <option value="B-" <?php echo $record['blood_type'] === 'B-' ? 'selected' : ''; ?>>B-</option>
                                <option value="AB+" <?php echo $record['blood_type'] === 'AB+' ? 'selected' : ''; ?>>AB+</option>
                                <option value="AB-" <?php echo $record['blood_type'] === 'AB-' ? 'selected' : ''; ?>>AB-</option>
                            </select>
                        </div>
                        <div class="form-group">
                            <label for="status">Status *</label>
                            <select id="status" name="status" required>
                                <option value="Active" <?php echo $record['status'] === 'Active' ? 'selected' : ''; ?>>Active</option>
                                <option value="Archived" <?php echo $record['status'] === 'Archived' ? 'selected' : ''; ?>>Archived</option>
                            </select>
                        </div>
                    </div>
                </div>
                
                <!-- Medical Information -->
                <div class="form-section">
                    <div class="section-title">Medical Information</div>
                    <div class="form-grid">
                        <div class="form-group full-width">
                            <label for="allergies">Allergies</label>
                            <textarea id="allergies" name="allergies"><?php echo htmlspecialchars($record['allergies'] ?? ''); ?></textarea>
                        </div>
                        <div class="form-group full-width">
                            <label for="medical_history">Medical History</label>
                            <textarea id="medical_history" name="medical_history"><?php echo htmlspecialchars($record['medical_history'] ?? ''); ?></textarea>
                        </div>
                        <div class="form-group full-width">
                            <label for="vaccination_record">Vaccination Records</label>
                            <textarea id="vaccination_record" name="vaccination_record"><?php echo htmlspecialchars($record['vaccination_record'] ?? ''); ?></textarea>
                        </div>
                    </div>
                </div>
                
                <!-- Emergency Contact -->
                <div class="form-section">
                    <div class="section-title">Emergency Contact</div>
                    <div class="form-grid">
                        <div class="form-group">
                            <label for="emergency_contact">Emergency Contact Name</label>
                            <input type="text" id="emergency_contact" name="emergency_contact" 
                                   value="<?php echo htmlspecialchars($record['emergency_contact'] ?? ''); ?>">
                        </div>
                        <div class="form-group">
                            <label for="emergency_phone">Emergency Contact Phone</label>
                            <input type="text" id="emergency_phone" name="emergency_phone" 
                                   value="<?php echo htmlspecialchars($record['emergency_phone'] ?? ''); ?>">
                        </div>
                    </div>
                </div>
                
                <!-- Form Actions -->
                <div class="form-actions">
                    <a href="view.php?id=<?php echo $record['id']; ?>" class="btn-cancel">Cancel</a>
                    <button type="submit" class="btn-submit"><i class="fas fa-save"></i> Save Changes</button>
                </div>
            </form>
        </div>
    </div>
</body>
</html>

