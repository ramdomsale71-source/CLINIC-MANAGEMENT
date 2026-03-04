<?php
/**
 * Module 1: Add New Medical Record
 * Only accessible by Nurse role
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

// Check if loaded in iframe
$isIframe = isset($_GET['iframe']) && $_GET['iframe'] === '1';

$error = '';
$formData = [];

// Pre-fill student_id from GET parameter if provided (from quick search)
if (isset($_GET['student_id']) && !empty($_GET['student_id'])) {
    $formData['student_id'] = sanitize($_GET['student_id']);
}

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Validate and sanitize input
    $studentId = sanitize($_POST['student_id'] ?? '');
    $fullName = sanitize($_POST['full_name'] ?? '');
    $courseGrade = sanitize($_POST['course_grade'] ?? '');
    $section = sanitize($_POST['section'] ?? '');
    $dob = sanitize($_POST['date_of_birth'] ?? '');
    $age = isset($_POST['age']) ? (int)$_POST['age'] : null;
    $sex = sanitize($_POST['sex'] ?? '');
    $bloodType = sanitize($_POST['blood_type'] ?? '');
    
    // Handle checkbox arrays - ensure they're always arrays
    $conditions = isset($_POST['conditions']) ? (is_array($_POST['conditions']) ? $_POST['conditions'] : [$_POST['conditions']]) : [];
    $vaccines = isset($_POST['vaccines']) ? (is_array($_POST['vaccines']) ? $_POST['vaccines'] : [$_POST['vaccines']]) : [];
    
    // Get textarea values
    $surgicalHistory = sanitize($_POST['surgical_history'] ?? '');
    $drugAllergies = sanitize($_POST['drug_allergies'] ?? '');
    $foodAllergies = sanitize($_POST['food_allergies'] ?? '');
    $maintenanceMeds = sanitize($_POST['maintenance_meds'] ?? '');
    $healthRemarks = sanitize($_POST['health_remarks'] ?? '');
    
    $emergencyContact = sanitize($_POST['emergency_contact'] ?? '');
    $emergencyPhone = sanitize($_POST['emergency_phone'] ?? '');
    
    // Prepare data for storage
    $drugAllergiesStr = !empty($drugAllergies) ? $drugAllergies : '';
    $foodAllergiesStr = !empty($foodAllergies) ? $foodAllergies : '';
    $maintenanceMedsStr = !empty($maintenanceMeds) ? $maintenanceMeds : '';
    
    // Store medical conditions separately (from checkboxes)
    $conditionsStr = !empty($conditions) ? implode(', ', $conditions) : '';
    
    // Store surgical history separately (from textarea)
    
    // Combine vaccines
    $vaccinationRecord = !empty($vaccines) ? implode(', ', $vaccines) : '';
    
    // Validation
    if (empty($studentId) || empty($fullName) || empty($courseGrade)) {
        $error = 'Student ID, Full Name, and Course/Grade are required';
    } else {
        try {
            // Check if student already exists in medical_records
            $checkStmt = $pdo->prepare('SELECT id FROM medical_records WHERE student_id = ?');
            $checkStmt->execute([$studentId]);
            
            if ($checkStmt->fetch()) {
                $error = 'Student ID already exists in the system';
            } else {
                // Check/Create student in students table first
                $studentCheckStmt = $pdo->prepare('SELECT id FROM students WHERE student_id = ?');
                $studentCheckStmt->execute([$studentId]);
                $studentExists = $studentCheckStmt->fetch();
                
                if (!$studentExists) {
                    // Create student record if doesn't exist
                    $createStudentStmt = $pdo->prepare("
                        INSERT INTO students 
                        (student_id, full_name, course, status, enrollment_year, created_at)
                        VALUES (?, ?, ?, ?, ?, NOW())
                    ");
                    $createStudentStmt->execute([
                        $studentId, 
                        $fullName, 
                        $courseGrade, 
                        'Enrolled',
                        date('Y')
                    ]);
                }
                
                // Insert medical record
                $stmt = $pdo->prepare("
                    INSERT INTO medical_records 
                    (student_id, full_name, course_grade, section, date_of_birth, age, sex, blood_type, 
                     drug_allergies, food_allergies, maintenance_meds,
                     surgical_history, medical_conditions, health_remarks,
                     vaccination_record, emergency_contact, emergency_phone, status, created_by, created_at)
                    VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, NOW())
                ");
                
                $result = $stmt->execute([
                    $studentId, $fullName, $courseGrade, $section, $dob, $age, $sex, 
                    $bloodType, $drugAllergiesStr, $foodAllergiesStr, $maintenanceMedsStr,
                    $surgicalHistory, $conditionsStr, $healthRemarks,
                    $vaccinationRecord, $emergencyContact, $emergencyPhone,
                    'Active', $_SESSION['user_id']
                ]);
                
                if ($result) {
                    logActivity($_SESSION['user_id'], 'CREATE_MEDICAL_RECORD', 'Created medical record for student: ' . $studentId, $pdo);
                    
                    // If loaded in iframe, close modal and refresh parent page
                    if (isset($_GET['iframe']) && $_GET['iframe'] === '1') {
                        echo "<script>
                            parent.closeAddModal();
                            parent.location.reload();
                        </script>";
                        exit;
                    }
                    
                    redirectWithMessage('index.php', 'Medical record created successfully', 'success');
                } else {
                    $error = 'Failed to create medical record';
                }
            }
        } catch (PDOException $e) {
            $error = 'Database error: ' . $e->getMessage();
            error_log($e->getMessage());
        }
    }
    
    $formData = [
        'student_id' => $studentId,
        'full_name' => $fullName,
        'course_grade' => $courseGrade,
        'section' => $section,
        'date_of_birth' => $dob,
        'age' => $age,
        'sex' => $sex,
        'blood_type' => $bloodType,
        'surgical_history' => $surgicalHistory,
        'drug_allergies' => $drugAllergies,
        'food_allergies' => $foodAllergies,
        'maintenance_meds' => $maintenanceMeds,
        'health_remarks' => $healthRemarks,
        'vaccination_record' => $vaccinationRecord,
        'emergency_contact' => $emergencyContact,
        'emergency_phone' => $emergencyPhone
    ];
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add Medical Record - Clinic System</title>
    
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
            max-width: 800px;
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
            transition: all 0.3s ease;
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
        
        .required::after {
            content: ' *';
            color: red;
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
    <nav class="navbar" <?php echo $isIframe ? 'style="display:none;"' : ''; ?>>
        <div class="navbar-brand"><i class="fas fa-hospital-alt"></i> Add Medical Record</div>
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
    
    <div style="padding: 15px 30px; border-bottom: 1px solid #e0e0e0; background: #f9fafb; <?php echo $isIframe ? 'display:none;' : ''; ?>">
        <a href="../../dashboard.php" style="color: #2E6F40; text-decoration: none; font-weight: 600;">← Back to Main Dashboard</a>
    </div>
    
    <!-- Main Content -->
    <div class="container" <?php echo $isIframe ? 'style="padding: 0; margin: 0; max-width: 100%;"' : ''; ?>>
        <div class="page-header" <?php echo $isIframe ? 'style="display:none;"' : ''; ?>>
            <h1 class="page-title"><i class="fas fa-clipboard-list"></i> Add New Medical Record</h1>
        </div>
        
        <div class="form-container">
            <?php if ($error): ?>
                <div class="message-alert error">
                    <?php echo htmlspecialchars($error); ?>
                </div>
            <?php endif; ?>
            
            <form method="POST" id="medicalForm">
                <!-- Student Information -->
                <div class="form-section">
                    <div class="section-title">Student Information</div>
                    <div class="form-grid">
                        <div class="form-group">
                            <label for="student_id" class="required">Student ID</label>
                            <input type="text" id="student_id" name="student_id" required 
                                   value="<?php echo htmlspecialchars($formData['student_id'] ?? ''); ?>"
                                   placeholder="e.g., STU-2024-001">
                        </div>
                        <div class="form-group">
                            <label for="full_name" class="required">Full Name</label>
                            <input type="text" id="full_name" name="full_name" required 
                                   value="<?php echo htmlspecialchars($formData['full_name'] ?? ''); ?>"
                                   placeholder="Student full name">
                        </div>
                        <div class="form-group">
                            <label for="course_grade" class="required">Course/Grade</label>
                            <input type="text" id="course_grade" name="course_grade" required 
                                   value="<?php echo htmlspecialchars($formData['course_grade'] ?? ''); ?>"
                                   placeholder="e.g., Grade 10-A">
                        </div>
                        <div class="form-group">
                            <label for="section">Section</label>
                            <input type="text" id="section" name="section" 
                                   value="<?php echo htmlspecialchars($formData['section'] ?? ''); ?>"
                                   placeholder="e.g., Section A">
                        </div>
                        <div class="form-group">
                            <label for="date_of_birth">Date of Birth</label>
                            <input type="date" id="date_of_birth" name="date_of_birth" 
                                   value="<?php echo htmlspecialchars($formData['date_of_birth'] ?? ''); ?>">
                        </div>
                        <div class="form-group">
                            <label for="age">Age</label>
                            <input type="number" id="age" name="age" min="1" max="150"
                                   value="<?php echo htmlspecialchars($formData['age'] ?? ''); ?>"
                                   placeholder="Age in years">
                        </div>
                        <div class="form-group">
                            <label for="sex">Sex/Gender</label>
                            <select id="sex" name="sex">
                                <option value="">Select Gender</option>
                                <option value="Male" <?php echo ($formData['sex'] ?? '') === 'Male' ? 'selected' : ''; ?>>Male</option>
                                <option value="Female" <?php echo ($formData['sex'] ?? '') === 'Female' ? 'selected' : ''; ?>>Female</option>
                                <option value="Other" <?php echo ($formData['sex'] ?? '') === 'Other' ? 'selected' : ''; ?>>Other</option>
                            </select>
                        </div>
                        <div class="form-group">
                            <label for="blood_type">Blood Type</label>
                            <select id="blood_type" name="blood_type">
                                <option value="">Select Blood Type</option>
                                <option value="O+" <?php echo ($formData['blood_type'] ?? '') === 'O+' ? 'selected' : ''; ?>>O+</option>
                                <option value="O-" <?php echo ($formData['blood_type'] ?? '') === 'O-' ? 'selected' : ''; ?>>O-</option>
                                <option value="A+" <?php echo ($formData['blood_type'] ?? '') === 'A+' ? 'selected' : ''; ?>>A+</option>
                                <option value="A-" <?php echo ($formData['blood_type'] ?? '') === 'A-' ? 'selected' : ''; ?>>A-</option>
                                <option value="B+" <?php echo ($formData['blood_type'] ?? '') === 'B+' ? 'selected' : ''; ?>>B+</option>
                                <option value="B-" <?php echo ($formData['blood_type'] ?? '') === 'B-' ? 'selected' : ''; ?>>B-</option>
                                <option value="AB+" <?php echo ($formData['blood_type'] ?? '') === 'AB+' ? 'selected' : ''; ?>>AB+</option>
                                <option value="AB-" <?php echo ($formData['blood_type'] ?? '') === 'AB-' ? 'selected' : ''; ?>>AB-</option>
                            </select>
                        </div>
                    </div>
                </div>
                
                <!-- Medical Information - Three Sections Layout -->
                <div class="form-section">
                    <div class="section-title">Medical Information</div>
                    <div style="display: grid; grid-template-columns: 1fr 1fr 1fr; gap: 30px; background: linear-gradient(to bottom, #ffffff 0%, #f9fbfd 100%); border: 2px solid #333; padding: 30px; border-radius: 5px;">
                        
                        <!-- Section 1: Past Illnesses & History -->
                        <div style="border-radius: 0; padding: 0; background: transparent;">
                            <div style="border-bottom: 3px solid #2E6F40; margin-bottom: 15px; padding-bottom: 10px; font-weight: 700; color: #253D2C; font-size: 13px;">SECTION 1: PAST ILLNESSES & HISTORY</div>
                            
                            <div style="font-weight: 600; margin-bottom: 10px; font-size: 13px;">Medical Conditions:</div>
                            <div style="margin-bottom: 15px;">
                                <div style="margin-bottom: 8px;"><label><input type="checkbox" name="conditions[]" value="Asthma" style="accent-color: #000; width: 16px; height: 16px; cursor: pointer;" <?php echo (isset($conditions) && in_array('Asthma', $conditions)) ? 'checked' : ''; ?>> Asthma</label></div>
                                <div style="margin-bottom: 8px;"><label><input type="checkbox" name="conditions[]" value="Heart Condition" style="accent-color: #000; width: 16px; height: 16px; cursor: pointer;" <?php echo (isset($conditions) && in_array('Heart Condition', $conditions)) ? 'checked' : ''; ?>> Heart Condition</label></div>
                                <div style="margin-bottom: 8px;"><label><input type="checkbox" name="conditions[]" value="Seizures" style="accent-color: #000; width: 16px; height: 16px; cursor: pointer;" <?php echo (isset($conditions) && in_array('Seizures', $conditions)) ? 'checked' : ''; ?>> Seizures</label></div>
                                <div style="margin-bottom: 8px;"><label><input type="checkbox" name="conditions[]" value="Chickenpox" style="accent-color: #000; width: 16px; height: 16px; cursor: pointer;" <?php echo (isset($conditions) && in_array('Chickenpox', $conditions)) ? 'checked' : ''; ?>> Chickenpox</label></div>
                                <div style="margin-bottom: 8px;"><label><input type="checkbox" name="conditions[]" value="Diabetes" style="accent-color: #000; width: 16px; height: 16px; cursor: pointer;" <?php echo (isset($conditions) && in_array('Diabetes', $conditions)) ? 'checked' : ''; ?>> Diabetes</label></div>
                                <div style="margin-bottom: 15px;"><label><input type="checkbox" name="conditions[]" value="Hypertension" style="accent-color: #000; width: 16px; height: 16px; cursor: pointer;" <?php echo (isset($conditions) && in_array('Hypertension', $conditions)) ? 'checked' : ''; ?>> Hypertension</label></div>
                            </div>
                            
                            <div style="font-weight: 600; margin-bottom: 8px; font-size: 13px;">Surgical History / Hospitalizations:</div>
                            <textarea id="surgical_history" name="surgical_history" style="width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 3px; font-family: inherit; min-height: 80px;" placeholder="e.g., Appendectomy (2018), hospitalizations..."><?php echo htmlspecialchars($formData['surgical_history'] ?? ''); ?></textarea>
                        </div>
                        
                        <!-- Section 2: Allergies & Alerts -->
                        <div style="border-radius: 0; padding: 0; background: transparent;">
                            <div style="border-bottom: 3px solid #d4751f; margin-bottom: 15px; padding-bottom: 10px; font-weight: 700; color: #253D2C; font-size: 13px;">SECTION 2: ALLERGIES & ALERTS</div>
                            
                            <div style="font-weight: 600; margin-bottom: 8px; font-size: 13px;">Drug Allergies:</div>
                            <textarea name="drug_allergies" style="width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 3px; font-family: inherit; min-height: 60px; margin-bottom: 15px;" placeholder="List drug allergies (e.g., Penicillin)"><?php echo htmlspecialchars($formData['drug_allergies'] ?? ''); ?></textarea>
                            
                            <div style="font-weight: 600; margin-bottom: 8px; font-size: 13px;">Food/Environmental Allergies:</div>
                            <textarea name="food_allergies" style="width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 3px; font-family: inherit; min-height: 60px; margin-bottom: 15px;" placeholder="List food/environmental allergies (e.g., Peanuts, Dust Mites)"><?php echo htmlspecialchars($formData['food_allergies'] ?? ''); ?></textarea>
                            
                            <div style="font-weight: 600; margin-bottom: 8px; font-size: 13px;">Current Medications (Maintenance):</div>
                            <textarea id="maintenance_meds" name="maintenance_meds" style="width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 3px; font-family: inherit; min-height: 60px;" placeholder="List current medications"><?php echo htmlspecialchars($formData['maintenance_meds'] ?? ''); ?></textarea>
                        </div>
                        
                        <!-- Section 3: Medical Notes (Staff Only) -->
                        <div style="border-radius: 0; padding: 0; background: transparent;">
                            <div style="border-bottom: 3px solid #d64545; margin-bottom: 15px; padding-bottom: 10px; font-weight: 700; color: #253D2C; font-size: 13px;">SECTION 3: MEDICAL NOTES</div>
                            
                            <div style="font-weight: 600; margin-bottom: 8px; font-size: 13px;">General Health Remarks:</div>
                            <textarea name="health_remarks" style="width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 3px; font-family: inherit; min-height: 80px; margin-bottom: 15px;" placeholder="Additional health notes and observations..."><?php echo htmlspecialchars($formData['health_remarks'] ?? ''); ?></textarea>
                            
                            <div style="font-weight: 600; margin-bottom: 10px; font-size: 13px;">Vaccination Status:</div>
                            <div>
                                <div style="margin-bottom: 8px;"><label><input type="checkbox" name="vaccines[]" value="Tetanus" style="accent-color: #000; width: 16px; height: 16px; cursor: pointer;" <?php echo (isset($vaccines) && in_array('Tetanus', $vaccines)) ? 'checked' : ''; ?>> Tetanus</label></div>
                                <div style="margin-bottom: 8px;"><label><input type="checkbox" name="vaccines[]" value="Hep B" style="accent-color: #000; width: 16px; height: 16px; cursor: pointer;" <?php echo (isset($vaccines) && in_array('Hep B', $vaccines)) ? 'checked' : ''; ?>> Hep B</label></div>
                                <div style="margin-bottom: 0;"><label><input type="checkbox" name="vaccines[]" value="COVID-19 (Fully Vaxxed)" style="accent-color: #000; width: 16px; height: 16px; cursor: pointer;" <?php echo (isset($vaccines) && in_array('COVID-19 (Fully Vaxxed)', $vaccines)) ? 'checked' : ''; ?>> COVID-19 (Fully Vaxxed)</label></div>
                            </div>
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
                                   value="<?php echo htmlspecialchars($formData['emergency_contact'] ?? ''); ?>"
                                   placeholder="Parent/Guardian name">
                        </div>
                        <div class="form-group">
                            <label for="emergency_phone">Emergency Contact Phone</label>
                            <input type="text" id="emergency_phone" name="emergency_phone" 
                                   value="<?php echo htmlspecialchars($formData['emergency_phone'] ?? ''); ?>"
                                   placeholder="Phone number">
                        </div>
                    </div>
                </div>
                
                <!-- Form Actions -->
                <div class="form-actions">
                    <a href="index.php" class="btn-cancel">Cancel</a>
                    <button type="submit" class="btn-submit"><i class="fas fa-pen"></i> Save Record</button>
                </div>
            </form>
        </div>
    </div>
    
    <script>
        // Form validation
        document.getElementById('medicalForm').addEventListener('submit', function(e) {
            const studentId = document.getElementById('student_id').value.trim();
            const fullName = document.getElementById('full_name').value.trim();
            const courseGrade = document.getElementById('course_grade').value.trim();
            
            if (!studentId || !fullName || !courseGrade) {
                e.preventDefault();
                alert('Please fill in all required fields');
                return false;
            }
        });
    </script>
</body>
</html>

