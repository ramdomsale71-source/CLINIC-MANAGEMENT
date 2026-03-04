<?php
/**
 * Module 4: Create Clearance Request
 * Only Nurse can create clearance requests
 */

session_start();
require_once '../../config/database.php';
require_once '../../config/constants.php';
require_once '../../includes/functions.php';

checkRoleAccess(ROLE_NURSE);

// Get user info
$userName = $_SESSION['full_name'] ?? $_SESSION['username'] ?? 'User';
$userRole = $_SESSION['role'] ?? 'Guest';

$error = '';

// Get active students
$studentStmt = $pdo->prepare('SELECT student_id, full_name FROM medical_records WHERE status = ? ORDER BY full_name');
$studentStmt->execute(['Active']);
$students = $studentStmt->fetchAll();

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $studentId = sanitize($_POST['student_id'] ?? '');
    $reasonForClearance = sanitize($_POST['reason_for_clearance'] ?? '');
    $expiryDate = sanitize($_POST['expiry_date'] ?? '');
    
    if (empty($studentId) || empty($reasonForClearance)) {
        $error = 'Student and reason for clearance are required';
    } else {
        try {
            $controlNumber = generateControlNumber();
            
            $stmt = $pdo->prepare("
                INSERT INTO medical_clearance 
                (student_id, clearance_status, reason_for_clearance, control_number, requested_by, expiry_date, created_at)
                VALUES (?, ?, ?, ?, ?, ?, NOW())
            ");
            
            $result = $stmt->execute([
                $studentId, 'Pending', $reasonForClearance, $controlNumber, $_SESSION['user_id'], $expiryDate ?: null
            ]);
            
            if ($result) {
                logActivity($_SESSION['user_id'], 'CREATE_CLEARANCE', 'Created clearance request for student: ' . $studentId, $pdo);
                redirectWithMessage('index.php', 'Clearance request created successfully. Control #: ' . $controlNumber, 'success');
            }
        } catch (PDOException $e) {
            $error = 'Database error: ' . $e->getMessage();
        }
    }
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Create Clearance Request - Clinic System</title>
    
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    
    <!-- Modern CSS -->
    <link rel="stylesheet" href="../../assets/css/modern-template.css">
    <link rel="stylesheet" href="../../assets/css/style-modern.css">
    
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        * {
            margin: 0; padding: 0; box-sizing: border-box;
        }
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #f5f6fa;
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
        .user-dropdown-btn .chevron {
            font-size: 12px;
            transition: transform 0.3s ease;
        }
        .user-dropdown-btn.open .chevron {
            transform: rotate(180deg);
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
        .container {
            max-width: 700px;
            margin: 0 auto;
            padding: 30px 20px;
        }
        .form-container {
            background: white;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.08);
        }
        .form-title {
            font-size: 24px;
            font-weight: 700;
            margin-bottom: 30px;
        }
        .form-group {
            display: flex;
            flex-direction: column;
            margin-bottom: 20px;
        }
        .form-group label {
            margin-bottom: 8px;
            font-weight: 600;
        }
        .form-group input,
        .form-group select,
        .form-group textarea {
            padding: 12px;
            border: 1px solid #ddd;
            border-radius: 5px;
            font-size: 14px;
        }
        .form-group textarea {
            resize: vertical;
            min-height: 100px;
        }
        .message-alert {
            background: #f8d7da;
            color: #721c24;
            padding: 15px;
            border-radius: 5px;
            margin-bottom: 20px;
        }
        .form-actions {
            display: flex;
            gap: 15px;
            justify-content: flex-end;
            margin-top: 30px;
        }
        .btn-submit, .btn-cancel {
            padding: 12px 30px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-weight: 600;
            text-decoration: none;
        }
        .btn-submit {
            background: linear-gradient(135deg, #2E6F40 0%, #253D2C 100%);
            color: white;
        }
        .btn-cancel {
            background: #eee;
            color: #333;
        }
    </style>
</head>
<body>
    <nav class="navbar">
        <div class="navbar-brand"><i class="fas fa-hospital-alt"></i> Create Clearance Request</div>
        <div class="navbar-right">
            <a href="../../dashboard.php" class="dashboard-link" title="Dashboard"><i class="fas fa-home"></i> Dashboard</a>
            <a href="#" class="help-link" title="Help & Support"><i class="fas fa-question-circle"></i> Help</a>
            <div class="user-info">
                <button class="user-dropdown-btn" onclick="toggleUserDropdown(event)">
                    <span><?php echo htmlspecialchars($userName); ?></span>
                    <span class="user-badge"><?php echo htmlspecialchars($userRole); ?></span>
                    <i class="fas fa-chevron-down chevron"></i>
                </button>
                <div class="user-dropdown-menu" id="userDropdown">
                    <a href="../../auth/logout.php"><i class="fas fa-sign-out-alt"></i> Logout</a>
                </div>
            </div>
        </div>
    </nav>
    
    <div class="container">
        <div class="form-container">
            <div class="form-title"><i class="fas fa-pen"></i> Create Medical Clearance Request</div>
            
            <?php if ($error): ?>
                <div class="message-alert"><?php echo htmlspecialchars($error); ?></div>
            <?php endif; ?>
            
            <form method="POST">
                <div class="form-group">
                    <label for="student_id">Select Student *</label>
                    <select id="student_id" name="student_id" required>
                        <option value="">-- Select Student --</option>
                        <?php foreach ($students as $student): ?>
                            <option value="<?php echo htmlspecialchars($student['student_id']); ?>">
                                <?php echo htmlspecialchars($student['student_id'] . ' - ' . $student['full_name']); ?>
                            </option>
                        <?php endforeach; ?>
                    </select>
                </div>
                
                <div class="form-group">
                    <label for="reason_for_clearance">Reason for Clearance *</label>
                    <select id="reason_for_clearance" name="reason_for_clearance" required>
                        <option value="">Select reason...</option>
                        <option value="Sports Participation">Sports Participation</option>
                        <option value="School Enrollment">School Enrollment</option>
                        <option value="Field Trip">Field Trip</option>
                        <option value="Scholarship">Scholarship</option>
                        <option value="Work Permit">Work Permit</option>
                        <option value="Other">Other</option>
                    </select>
                </div>
                
                <div class="form-group">
                    <label for="expiry_date">Certificate Expiry Date</label>
                    <input type="date" id="expiry_date" name="expiry_date">
                </div>
                
                <div class="form-actions">
                    <a href="index.php" class="btn-cancel">Cancel</a>
                    <button type="submit" class="btn-submit"><i class="fas fa-check-circle"></i> Create Request</button>
                </div>
            </form>
        </div>
    </div>
    <script>
        // User dropdown toggle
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
        
        // Close dropdown when clicking outside
        document.addEventListener('click', function(event) {
            const userInfo = document.querySelector('.user-info');
            if (!userInfo.contains(event.target)) {
                document.getElementById('userDropdown').classList.remove('open');
                document.querySelector('.user-dropdown-btn').classList.remove('open');
            }
        });
    </script>
</body>
</html>

