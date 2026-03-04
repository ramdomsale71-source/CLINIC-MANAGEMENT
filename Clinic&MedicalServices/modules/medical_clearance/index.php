<?php
/**
 * Medical Clearance Module
 * Issue and manage medical clearances for students
 */

session_start();
require_once '../../config/database.php';
require_once '../../config/constants.php';
require_once '../../includes/functions.php';

checkRoleAccess([ROLE_NURSE, ROLE_DOCTOR]);

// Get user info
$userName = $_SESSION['full_name'] ?? $_SESSION['username'] ?? 'User';
$userRole = $_SESSION['role'] ?? 'Guest';

$student = null;
$searchError = '';
$studentId = '';
$lastCheckupDate = '-';

// Handle search
if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['action']) && $_POST['action'] === 'search') {
    $studentId = sanitize($_POST['student_id'] ?? '');
    
    if (!empty($studentId)) {
        try {
            $stmt = $pdo->prepare('
                SELECT id, student_id, full_name, course, status, enrollment_year 
                FROM students 
                WHERE student_id = ? AND status = ?
                LIMIT 1
            ');
            $stmt->execute([$studentId, 'Enrolled']);
            $student = $stmt->fetch();
            
            if (!$student) {
                $searchError = 'Student not found or not enrolled';
            } else {
                // Get most recent consultation date (Last Checkup)
                $consultationStmt = $pdo->prepare('
                    SELECT visit_date 
                    FROM consultations 
                    WHERE student_id = ?
                    ORDER BY visit_date DESC 
                    LIMIT 1
                ');
                $consultationStmt->execute([$studentId]);
                $consultation = $consultationStmt->fetch();
                
                if ($consultation) {
                    $lastCheckupDate = date('M d, Y', strtotime($consultation['visit_date']));
                } else {
                    $lastCheckupDate = 'No consultation records';
                }
            }
        } catch (PDOException $e) {
            $searchError = 'Database error: ' . $e->getMessage();
        }
    } else {
        $searchError = 'Please enter a student ID';
    }
}

// Handle clearance issuance
if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['action']) && $_POST['action'] === 'issue') {
    $sId = isset($_POST['student_id']) ? (int)$_POST['student_id'] : 0;
    $clearancePurpose = sanitize($_POST['clearance_purpose'] ?? '');
    $physicalExam = sanitize($_POST['physical_exam'] ?? '');
    $dentalCheckup = sanitize($_POST['dental_checkup'] ?? '');
    $chestXray = sanitize($_POST['chest_xray'] ?? '');
    $drugTest = sanitize($_POST['drug_test'] ?? '');
    $overallFindings = sanitize($_POST['overall_findings'] ?? '');
    
    // Validate requirements
    $purposeRequirements = [
        'Annual Enrollment' => ['physical_exam', 'dental_checkup', 'chest_xray'],
        'Sports' => ['physical_exam', 'chest_xray'],
        'Field Trip' => ['physical_exam'],
        'OJT' => ['physical_exam']
    ];
    
    if ($sId && $student && $student['id'] == $sId && !empty($clearancePurpose)) {
        // Check if required fields are completed and not failed
        $requiredFields = $purposeRequirements[$clearancePurpose] ?? [];
        $canIssue = true;
        $failureReason = '';
        
        foreach ($requiredFields as $field) {
            $fieldValue = $$field; // Variable variable
            if (empty($fieldValue)) {
                $canIssue = false;
                $failureReason = ucwords(str_replace('_', ' ', $field)) . ' is required';
                break;
            }
            if ($fieldValue === 'failed') {
                $canIssue = false;
                $failureReason = ucwords(str_replace('_', ' ', $field)) . ' failed - cannot issue clearance';
                break;
            }
        }
        
        if (!$canIssue) {
            $searchError = $failureReason . '. Student cannot be cleared.';
        } else {
            try {
                // Create clearance record
                $validUntil = date('Y-m-d', strtotime('+1 year'));
                
                $stmt = $pdo->prepare("
                    INSERT INTO medical_clearances 
                    (student_id, clearance_purpose, physical_exam, dental_checkup, chest_xray, drug_test, overall_findings, valid_until, issued_by, issued_at)
                    VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, NOW())
                ");
                
                $result = $stmt->execute([
                    $sId,
                    $clearancePurpose,
                    $physicalExam,
                    $dentalCheckup,
                    $chestXray,
                    $drugTest,
                    $overallFindings,
                    $validUntil,
                    $_SESSION['user_id']
                ]);
                
                if ($result) {
                    logActivity($_SESSION['user_id'], 'ISSUE_CLEARANCE', 'Issued medical clearance for student: ' . $student['full_name'], $pdo);
                    // Get the newly created clearance ID
                    $clearanceId = $pdo->lastInsertId();
                    redirectWithMessage('certificate.php?id=' . $clearanceId, 'Medical clearance issued successfully!', 'success');
                }
            } catch (PDOException $e) {
                $searchError = 'Error: ' . $e->getMessage();
            }
        }
    }
}

$message = getFlashMessage();
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Issue Medical Clearance - Clinic System</title>
    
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
        
        .navbar-right a {
            color: white;
            text-decoration: none;
            cursor: pointer;
            font-weight: 600;
            transition: all 0.3s ease;
        }
        
        .navbar-right a:hover {
            text-decoration: underline;
        }
        
        .container {
            max-width: 1000px;
            margin: 0 auto;
            padding: 30px 20px;
        }
        
        .back-link {
            color: #2E6F40;
            text-decoration: none;
            margin-bottom: 20px;
            display: block;
            font-weight: 600;
            font-size: 14px;
            transition: all 0.3s ease;
        }
        
        .back-link:hover {
            text-decoration: underline;
        }
        
        .page-title {
            font-size: 28px;
            font-weight: 700;
            color: #333;
            margin-bottom: 30px;
            padding-bottom: 15px;
            border-bottom: 2px solid #e0e0e0;
        }
        
        .search-box {
            display: flex;
            gap: 10px;
            margin-bottom: 20px;
        }
        
        .search-box input {
            flex: 1;
            padding: 12px 15px;
            border: 1px solid #ddd;
            border-radius: 5px;
            font-size: 14px;
        }
        
        .search-box button {
            padding: 12px 30px;
            background: #2E6F40;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-weight: 600;
            transition: all 0.3s ease;
        }
        
        .search-box button:hover {
            background: #253D2C;
        }
        
        .student-profile {
            background: white;
            border: 1px solid #ddd;
            padding: 20px;
            border-radius: 8px;
            margin-bottom: 20px;
            display: grid;
            grid-template-columns: 1fr 1fr 1fr 1fr;
            gap: 15px;
        }
        
        .profile-item {
            font-size: 13px;
        }
        
        .profile-item-label {
            font-weight: 600;
            color: #666;
            margin-bottom: 5px;
        }
        
        .profile-item-value {
            font-size: 14px;
            color: #333;
            font-weight: 500;
        }
        
        .section {
            background: white;
            border: 1px solid #ddd;
            padding: 20px;
            border-radius: 8px;
            margin-bottom: 20px;
        }
        
        .section-title {
            font-size: 14px;
            font-weight: 700;
            color: #333;
            text-transform: uppercase;
            margin-bottom: 15px;
            padding-bottom: 10px;
            border-bottom: 2px solid #f0f0f0;
        }
        
        .form-group {
            margin-bottom: 15px;
        }
        
        .form-group label {
            display: block;
            font-weight: 600;
            margin-bottom: 8px;
            font-size: 14px;
        }
        
        .form-group select,
        .form-group textarea {
            width: 100%;
            padding: 12px;
            border: 1px solid #ddd;
            border-radius: 5px;
            font-size: 14px;
            font-family: inherit;
        }
        
        .form-group textarea {
            resize: vertical;
            min-height: 100px;
        }
        
        .requirements-table {
            width: 100%;
            border-collapse: collapse;
            background: white;
        }
        
        .requirements-table thead {
            background: #f8f9fa;
        }
        
        .requirements-table th,
        .requirements-table td {
            padding: 12px 15px;
            text-align: left;
            border-bottom: 1px solid #e0e0e0;
            font-size: 13px;
        }
        
        .requirements-table th {
            font-weight: 700;
            color: #333;
        }
        
        .requirements-table tbody tr:hover {
            background: #f9fafb;
        }
        
        .status-select {
            padding: 8px;
            border: 1px solid #ddd;
            border-radius: 3px;
            font-size: 13px;
            cursor: pointer;
        }
        
        .status-select.passed {
            background-color: #d4edda;
            color: #155724;
        }
        
        .status-select.failed {
            background-color: #f8d7da;
            color: #721c24;
        }
        
        .status-select.na {
            background-color: #e2e3e5;
            color: #383d41;
        }
        
        .remarks-input {
            padding: 8px;
            border: 1px solid #ddd;
            border-radius: 3px;
            font-size: 13px;
            width: 100%;
        }
        
        .remarks-input:disabled {
            background-color: #e9ecef;
            cursor: not-allowed;
            color: #6c757d;
        }
        
        .status-select:disabled {
            background-color: #e9ecef !important;
            cursor: not-allowed;
            color: #6c757d;
        }
        
        .clearance-status {
            background: #f8d7da;
            border: 1px solid #f5c6cb;
            padding: 15px;
            border-radius: 5px;
            color: #721c24;
            font-weight: 600;
            margin-bottom: 15px;
            border-left: 4px solid #dc3545;
            transition: all 0.3s ease;
        }
        
        .info-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
            margin-bottom: 15px;
        }
        
        .info-item {
            font-size: 13px;
        }
        
        .info-label {
            font-weight: 600;
            color: #666;
            margin-bottom: 5px;
        }
        
        .info-value {
            font-size: 14px;
            color: #333;
            font-weight: 500;
        }
        
        .button-group {
            display: flex;
            gap: 15px;
            justify-content: flex-end;
            margin-top: 30px;
        }
        
        .btn {
            padding: 12px 30px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-weight: 600;
            font-size: 14px;
            transition: all 0.3s ease;
        }
        
        .btn-primary {
            background: linear-gradient(135deg, #2E6F40 0%, #253D2C 100%);
            color: white;
        }
        
        .btn-primary:hover {
            box-shadow: 0 4px 12px rgba(102, 126, 234, 0.4);
        }
        
        .btn-secondary {
            background: white;
            border: 1px solid #ddd;
            color: #333;
        }
        
        .btn-secondary:hover {
            background: #f5f5f5;
        }
        
        .error-message {
            background: #f8d7da;
            color: #721c24;
            padding: 15px;
            border-radius: 5px;
            margin-bottom: 20px;
            border-left: 4px solid #f5c6cb;
        }
        
        .success-message {
            background: #d4edda;
            color: #155724;
            padding: 15px;
            border-radius: 5px;
            margin-bottom: 20px;
            border-left: 4px solid #c3e6cb;
        }
        
        .hidden {
            display: none;
        }
    </style>
</head>
<body>
    <!-- Sidebar Navigation -->
    
    <nav class="navbar">
        <div class="navbar-brand"><i class="fas fa-hospital-alt"></i> Issue Medical Clearance</div>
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
    
    <div style="padding: 15px 30px; border-bottom: 1px solid #e0e0e0; background: #f9fafb;">
        <a href="../../dashboard.php" style="color: #2E6F40; text-decoration: none; font-weight: 600;">← Back to Main Dashboard</a>
    </div>
    
    <div class="container">
        
        <h1 class="page-title"> Issue Medical Clearance</h1>
        
        <?php if ($message): ?>
            <div class="success-message">
                <?php echo htmlspecialchars($message['text']); ?>
            </div>
        <?php endif; ?>
        
        <?php if ($searchError): ?>
            <div class="error-message">
                <?php echo htmlspecialchars($searchError); ?>
            </div>
        <?php endif; ?>
        
        <!-- Search Form -->
        <form method="POST" class="search-box">
            <input type="hidden" name="action" value="search">
            <input type="text" name="student_id" placeholder="[ Search Student ID: 2024-00123 ]" 
                   value="<?php echo htmlspecialchars($studentId); ?>" required>
            <button type="submit">[SEARCH]</button>
        </form>
        
        <?php if ($student): ?>
        <!-- Student Profile -->
        <div class="student-profile">
            <div class="profile-item">
                <div class="profile-item-label">Name:</div>
                <div class="profile-item-value"><?php echo htmlspecialchars($student['full_name']); ?></div>
            </div>
            <div class="profile-item">
                <div class="profile-item-label">Course:</div>
                <div class="profile-item-value"><?php echo htmlspecialchars($student['course'] ?? '-'); ?></div>
            </div>
            <div class="profile-item">
                <div class="profile-item-label">Status:</div>
                <div class="profile-item-value"><?php echo htmlspecialchars($student['status']); ?></div>
            </div>
            <div class="profile-item">
                <div class="profile-item-label">Last Checkup:</div>
                <div class="profile-item-value"><?php echo htmlspecialchars($lastCheckupDate); ?></div>
            </div>
        </div>
        
        <!-- Previous Clearances -->
        <?php
        try {
            $prevStmt = $pdo->prepare('
                SELECT id, clearance_purpose, valid_until, issued_at
                FROM medical_clearances
                WHERE student_id = ?
                ORDER BY issued_at DESC
                LIMIT 5
            ');
            $prevStmt->execute([$student['id']]);
            $previousClearances = $prevStmt->fetchAll();
            
            if (!empty($previousClearances)):
        ?>
        <div class="section" style="background: #f9f9f9; margin-bottom: 30px;">
            <div class="section-title">Previous Clearances</div>
            <table class="requirements-table">
                <thead>
                    <tr>
                        <th>Purpose</th>
                        <th>Issued Date</th>
                        <th>Valid Until</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <?php foreach ($previousClearances as $prev): ?>
                    <tr>
                        <td><?php echo htmlspecialchars($prev['clearance_purpose']); ?></td>
                        <td><?php echo date('M d, Y', strtotime($prev['issued_at'])); ?></td>
                        <td><?php echo date('M d, Y', strtotime($prev['valid_until'])); ?></td>
                        <td><a href="certificate.php?id=<?php echo $prev['id']; ?>" style="color: #2E6F40; text-decoration: none; font-weight: 600;" title="View Certificate">[View]</a></td>
                    </tr>
                    <?php endforeach; ?>
                </tbody>
            </table>
        </div>
        <?php 
            endif;
        } catch (PDOException $e) {
            // Silently fail if query doesn't work
        }
        ?>
        
        <!-- Clearance Form -->
        <form method="POST" onsubmit="handleFormSubmit(event)">
            <input type="hidden" name="action" value="issue">
            <input type="hidden" name="student_id" value="<?php echo $student['id']; ?>">
            
            <!-- Step 1: Clearance Purpose -->
            <div class="section">
                <div class="section-title">STEP 1: CLEARANCE PURPOSE</div>
                <div class="form-group">
                    <label>Select Purpose: 
                        <select name="clearance_purpose" required>
                            <option value="">-- Select Purpose --</option>
                            <option value="Annual Enrollment">Annual Enrollment</option>
                            <option value="Sports">Sports</option>
                            <option value="Field Trip">Field Trip</option>
                            <option value="OJT">OJT</option>
                        </select>
                        (Others: Sports, Field Trip, OJT)
                    </label>
                </div>
            </div>
            
            <!-- Step 2: Health Requirements -->
            <div class="section">
                <div class="section-title">STEP 2: HEALTH REQUIREMENTS CHECKLIST</div>
                <table class="requirements-table">
                    <thead>
                        <tr>
                            <th>Requirement</th>
                            <th style="width: 120px;">Status</th>
                            <th>Remarks</th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr class="requirement-row" data-requirement="physical_exam">
                            <td><strong>Physical Exam</strong></td>
                            <td>
                                <select name="physical_exam" class="status-select requirement-status" onchange="updateClearanceStatus()">
                                    <option value="">-- Select --</option>
                                    <option value="passed"><i class="fas fa-check"></i> PASSED</option>
                                    <option value="failed"><i class="fas fa-times"></i> FAILED</option>
                                    <option value="na">N/A</option>
                                </select>
                            </td>
                            <td><input type="text" name="physical_exam_remarks" class="remarks-input" placeholder="Normal / Notes..."></td>
                        </tr>
                        <tr class="requirement-row" data-requirement="dental_checkup">
                            <td><strong>Dental Checkup</strong></td>
                            <td>
                                <select name="dental_checkup" class="status-select requirement-status" onchange="updateClearanceStatus()">
                                    <option value="">-- Select --</option>
                                    <option value="passed"><i class="fas fa-check"></i> PASSED</option>
                                    <option value="failed"><i class="fas fa-times"></i> FAILED</option>
                                    <option value="na">N/A</option>
                                </select>
                            </td>
                            <td><input type="text" name="dental_checkup_remarks" class="remarks-input" placeholder="Prophylaxis / Needs dental work..."></td>
                        </tr>
                        <tr class="requirement-row" data-requirement="chest_xray">
                            <td><strong>Chest X-Ray</strong></td>
                            <td>
                                <select name="chest_xray" class="status-select requirement-status" onchange="updateClearanceStatus()">
                                    <option value="">-- Select --</option>
                                    <option value="passed"><i class="fas fa-check"></i> PASSED</option>
                                    <option value="failed"><i class="fas fa-times"></i> FAILED</option>
                                    <option value="na">N/A</option>
                                </select>
                            </td>
                            <td><input type="text" name="chest_xray_remarks" class="remarks-input" placeholder="Clear results / Findings..."></td>
                        </tr>
                        <tr class="requirement-row" data-requirement="drug_test">
                            <td><strong>Drug Test</strong> (If applicable)</td>
                            <td>
                                <select name="drug_test" class="status-select requirement-status" onchange="updateClearanceStatus()">
                                    <option value="">-- Select --</option>
                                    <option value="passed"><i class="fas fa-check"></i> PASSED</option>
                                    <option value="failed"><i class="fas fa-times"></i> FAILED</option>
                                    <option value="na">N/A</option>
                                </select>
                            </td>
                            <td><input type="text" name="drug_test_remarks" class="remarks-input" placeholder="Negative / Remarks..."></td>
                        </tr>
                    </tbody>
                </table>
                
                <div class="form-group" style="margin-top: 20px;">
                    <label>Overall Findings:</label>
                    <textarea name="overall_findings" placeholder="Doctor's Assessment: Fit for Enrollment. No restrictions." style="min-height: 100px;"></textarea>
                </div>
            </div>
            
            <!-- Step 3: Issuance -->
            <div class="section">
                <div class="section-title">STEP 3: ISSUANCE</div>
                
                <div class="clearance-status" id="clearanceStatusDisplay">
                    <i class="fas fa-exclamation-triangle"></i> Clearance Status: [ PENDING - Mark Requirements Below ]
                </div>
                
                <div class="info-row">
                    <div class="info-item">
                        <div class="info-label">Issued Date:</div>
                        <div class="info-value"><?php echo date('M d, Y'); ?></div>
                    </div>
                    <div class="info-item">
                        <div class="info-label">Valid Until:</div>
                        <div class="info-value"><?php echo date('M d, Y', strtotime('+1 year')); ?></div>
                    </div>
                </div>
                
                <div class="button-group">
                    <button type="button" class="btn btn-secondary" onclick="previewCertificate()">PREVIEW CERTIFICATE</button>
                    <button type="submit" class="btn btn-primary">PRINT / ISSUE CLEARANCE</button>
                </div>
            </div>
        </form>
        
        <?php else: ?>
        <div style="text-align: center; padding: 40px; color: #999;">
            <p style="font-size: 16px; margin-bottom: 10px;">Search for a student to issue medical clearance</p>
            <p style="font-size: 13px;">Enter student ID above and click [SEARCH]</p>
        </div>
        <?php endif; ?>
    </div>
    
    <script>
        // Handle form submission - show professional certificate template
        function handleFormSubmit(event) {
            event.preventDefault();
            
            const purpose = document.querySelector('select[name="clearance_purpose"]').value;
            
            if (!purpose) {
                alert('Please select a clearance purpose first');
                return false;
            }
            
            // Gather all form data
            const studentName = document.querySelector('.student-profile .profile-item-value').textContent;
            const studentIdInput = document.querySelector('input[name="student_id"]').value;
            const studentCourse = document.querySelectorAll('.student-profile .profile-item-value')[1].textContent;
            const findings = document.querySelector('textarea[name="overall_findings"]').value;
            
            // Gather all requirements
            const requirements = {};
            
            // Physical Exam
            const physicalExamStatus = document.querySelector('select[name="physical_exam"]').value;
            if (physicalExamStatus) {
                requirements.physical_exam = {
                    status: physicalExamStatus,
                    remarks: document.querySelector('input[name="physical_exam_remarks"]').value || '-'
                };
            }
            
            // Dental Checkup
            const dentalStatus = document.querySelector('select[name="dental_checkup"]').value;
            if (dentalStatus) {
                requirements.dental_checkup = {
                    status: dentalStatus,
                    remarks: document.querySelector('input[name="dental_checkup_remarks"]').value || '-'
                };
            }
            
            // Chest X-Ray
            const chestStatus = document.querySelector('select[name="chest_xray"]').value;
            if (chestStatus) {
                requirements.chest_xray = {
                    status: chestStatus,
                    remarks: document.querySelector('input[name="chest_xray_remarks"]').value || '-'
                };
            }
            
            // Drug Test
            const drugStatus = document.querySelector('select[name="drug_test"]').value;
            if (drugStatus) {
                requirements.drug_test = {
                    status: drugStatus,
                    remarks: document.querySelector('input[name="drug_test_remarks"]').value || '-'
                };
            }
            
            // Prepare clearance data for localStorage
            const clearanceData = {
                studentName: studentName,
                studentId: studentIdInput,
                studentCourse: studentCourse,
                clearancePurpose: purpose,
                issuedDate: new Date().toLocaleDateString('en-US', { year: 'numeric', month: 'short', day: 'numeric' }),
                validUntil: new Date(Date.now() + 365 * 24 * 60 * 60 * 1000).toLocaleDateString('en-US', { year: 'numeric', month: 'short', day: 'numeric' }),
                issuedBy: 'Medical Officer',
                overallFindings: findings || 'Fit for purpose stated above.',
                requirements: requirements
            };
            
            // Store in localStorage
            localStorage.setItem('clearanceData', JSON.stringify(clearanceData));
            
            // Open certificate window
            window.open('certificate_template.html', 'ClearanceCertificate', 'width=1000,height=800');
            
            // Submit form asynchronously after a tiny delay to prevent blocking
            const form = event.target;
            const formData = new FormData(form);
            
            // Use requestIdleCallback if available, fallback to setTimeout
            if (window.requestIdleCallback) {
                requestIdleCallback(() => {
                    fetch(window.location.href, {
                        method: 'POST',
                        body: formData
                    }).catch(() => {});
                });
            } else {
                setTimeout(() => {
                    navigator.sendBeacon(window.location.href, formData);
                }, 10);
            }
            
            return false;
        }
        
        // Define purpose-requirement mappings
        const purposeRequirements = {
            'Annual Enrollment': ['physical_exam', 'dental_checkup', 'chest_xray'],
            'Sports': ['physical_exam', 'chest_xray'],
            'Field Trip': ['physical_exam'],
            'OJT': ['physical_exam']
        };
        
        // Update clearance status based on requirements
        function updateClearanceStatus() {
            const purpose = document.querySelector('select[name="clearance_purpose"]').value;
            const statusDisplay = document.getElementById('clearanceStatusDisplay');
            
            if (!purpose) {
                statusDisplay.innerHTML = '<i class="fas fa-exclamation-triangle"></i> Clearance Status: [ SELECT PURPOSE FIRST ]';
                statusDisplay.style.background = '#fff3cd';
                statusDisplay.style.borderLeft = '4px solid #ffc107';
                statusDisplay.style.color = '#856404';
                return;
            }
            
            // Get required fields for this purpose
            const requiredFields = purposeRequirements[purpose] || [];
            let allRequired = true;
            let anyFailed = false;
            
            requiredFields.forEach(field => {
                const statusSelect = document.querySelector(`select[name="${field}"]`);
                if (statusSelect) {
                    const value = statusSelect.value;
                    if (!value) {
                        allRequired = false;
                    } else if (value === 'failed') {
                        anyFailed = true;
                    }
                }
            });
            
            // Determine status
            if (!allRequired) {
                statusDisplay.innerHTML = '<i class="fas fa-exclamation-triangle"></i> Clearance Status: [ PENDING - Complete all required checks ]';
                statusDisplay.style.background = '#fff3cd';
                statusDisplay.style.borderLeft = '4px solid #ffc107';
                statusDisplay.style.color = '#856404';
            } else if (anyFailed) {
                statusDisplay.innerHTML = '<i class="fas fa-times-circle"></i> Clearance Status: [ NOT CLEARED - Some requirements failed ]';
                statusDisplay.style.background = '#f8d7da';
                statusDisplay.style.borderLeft = '4px solid #dc3545';
                statusDisplay.style.color = '#721c24';
            } else {
                statusDisplay.innerHTML = '<i class="fas fa-check-circle"></i> Clearance Status: [ CLEARED (GREEN) - All requirements passed ]';
                statusDisplay.style.background = '#d4edda';
                statusDisplay.style.borderLeft = '4px solid #28a745';
                statusDisplay.style.color = '#155724';
            }
        }
        
        // Update requirement field visibility based on purpose
        function updateRequiredFields() {
            const purpose = document.querySelector('select[name="clearance_purpose"]').value;
            const requiredFields = purposeRequirements[purpose] || [];
            
            // Enable/disable fields based on whether they're required
            document.querySelectorAll('.requirement-row').forEach(row => {
                const field = row.dataset.requirement;
                const statusSelect = row.querySelector('.status-select');
                const remarksInput = row.querySelector('.remarks-input');
                const requirementLabel = row.querySelector('td:first-child strong');
                
                if (requiredFields.includes(field)) {
                    // Required field - enable it
                    statusSelect.disabled = false;
                    remarksInput.disabled = false;
                    row.style.opacity = '1';
                    row.style.pointerEvents = 'auto';
                    requirementLabel.innerHTML = '<i class="fas fa-cog"></i> ' + field.replace(/_/g, ' ').replace(/\b\w/g, l => l.toUpperCase());
                } else {
                    // Not required - disable it
                    statusSelect.disabled = true;
                    remarksInput.disabled = true;
                    statusSelect.value = ''; // Reset value
                    remarksInput.value = '';
                    row.style.opacity = '0.5';
                    row.style.pointerEvents = 'none';
                    requirementLabel.innerHTML = field.replace(/_/g, ' ').replace(/\b\w/g, l => l.toUpperCase()) + ' (Not Required)';
                }
                
                // Update styling for disabled state
                if (statusSelect.disabled) {
                    statusSelect.style.background = '#e9ecef';
                    statusSelect.style.cursor = 'not-allowed';
                    statusSelect.classList.remove('passed', 'failed', 'na');
                } else {
                    statusSelect.style.background = '';
                    statusSelect.style.cursor = 'pointer';
                }
            });
            
            updateClearanceStatus();
        }
        
        document.addEventListener('DOMContentLoaded', function() {
            // Add event listener to purpose dropdown
            const purposeSelect = document.querySelector('select[name="clearance_purpose"]');
            if (purposeSelect) {
                purposeSelect.addEventListener('change', updateRequiredFields);
                updateRequiredFields(); // Initialize on page load
            }
            
            // Add event listeners to all status selects with color update
            document.querySelectorAll('.status-select').forEach(select => {
                select.addEventListener('change', function() {
                    if (this.value === 'passed') {
                        this.classList.add('passed');
                        this.classList.remove('failed', 'na');
                    } else if (this.value === 'failed') {
                        this.classList.add('failed');
                        this.classList.remove('passed', 'na');
                    } else if (this.value === 'na') {
                        this.classList.add('na');
                        this.classList.remove('passed', 'failed');
                    }
                });
            });
        });
        
        function previewCertificate() {
            const purpose = document.querySelector('select[name="clearance_purpose"]').value;
            
            if (!purpose) {
                alert('Please select a clearance purpose first');
                return;
            }
            
            // Gather all form data
            const studentName = document.querySelector('.student-profile .profile-item-value').textContent;
            const studentIdInput = document.querySelector('input[name="student_id"]').value;
            const studentCourse = document.querySelectorAll('.student-profile .profile-item-value')[1].textContent;
            const findings = document.querySelector('textarea[name="overall_findings"]').value;
            
            // Gather all requirements
            const requirements = {};
            
            // Physical Exam
            const physicalExamStatus = document.querySelector('select[name="physical_exam"]').value;
            if (physicalExamStatus) {
                requirements.physical_exam = {
                    status: physicalExamStatus,
                    remarks: document.querySelector('input[name="physical_exam_remarks"]').value || '-'
                };
            }
            
            // Dental Checkup
            const dentalStatus = document.querySelector('select[name="dental_checkup"]').value;
            if (dentalStatus) {
                requirements.dental_checkup = {
                    status: dentalStatus,
                    remarks: document.querySelector('input[name="dental_checkup_remarks"]').value || '-'
                };
            }
            
            // Chest X-Ray
            const chestStatus = document.querySelector('select[name="chest_xray"]').value;
            if (chestStatus) {
                requirements.chest_xray = {
                    status: chestStatus,
                    remarks: document.querySelector('input[name="chest_xray_remarks"]').value || '-'
                };
            }
            
            // Drug Test
            const drugStatus = document.querySelector('select[name="drug_test"]').value;
            if (drugStatus) {
                requirements.drug_test = {
                    status: drugStatus,
                    remarks: document.querySelector('input[name="drug_test_remarks"]').value || '-'
                };
            }
            
            // Prepare clearance data for localStorage
            const clearanceData = {
                studentName: studentName,
                studentId: studentIdInput,
                studentCourse: studentCourse,
                clearancePurpose: purpose,
                issuedDate: new Date().toLocaleDateString('en-US', { year: 'numeric', month: 'short', day: 'numeric' }),
                validUntil: new Date(Date.now() + 365 * 24 * 60 * 60 * 1000).toLocaleDateString('en-US', { year: 'numeric', month: 'short', day: 'numeric' }),
                issuedBy: 'Medical Officer',
                overallFindings: findings || 'Fit for purpose stated above.',
                requirements: requirements
            };
            
            // Store in localStorage and open template
            localStorage.setItem('clearanceData', JSON.stringify(clearanceData));
            window.open('certificate_template.html', 'ClearanceCertificate', 'width=1000,height=800');
        }
    </script>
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

