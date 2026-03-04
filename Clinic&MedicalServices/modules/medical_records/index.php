<?php
/**
 * Module 1: Student Medical Records
 * List all medical records with search and filtering
 */

session_start();
require_once '../../config/database.php';
require_once '../../config/constants.php';
require_once '../../includes/functions.php';

// Check authentication
checkRoleAccess([ROLE_NURSE, ROLE_DOCTOR]);

// Get user info
$userName = $_SESSION['full_name'] ?? $_SESSION['username'] ?? 'User';
$userRole = $_SESSION['role'] ?? 'Guest';

// Get current page
$page = isset($_GET['page']) ? (int)$_GET['page'] : 1;
$search = isset($_GET['search']) ? sanitize($_GET['search']) : '';
$itemsPerPage = 10;

// Handle update form submission
if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['action']) && $_POST['action'] === 'update_record') {
    try {
        $recordId = (int)$_POST['record_id'];
        $surgicalHistory = sanitize($_POST['surgical_history'] ?? '');
        $drugAllergies = sanitize($_POST['drug_allergies'] ?? '');
        $foodAllergies = sanitize($_POST['food_allergies'] ?? '');
        $maintenanceMeds = sanitize($_POST['maintenance_meds'] ?? '');
        $healthRemarks = sanitize($_POST['health_remarks'] ?? '');
        
        // Handle checkbox data
        $conditions = isset($_POST['conditions']) ? (is_array($_POST['conditions']) ? $_POST['conditions'] : [$_POST['conditions']]) : [];
        $vaccines = isset($_POST['vaccines']) ? (is_array($_POST['vaccines']) ? $_POST['vaccines'] : [$_POST['vaccines']]) : [];
        
        // Convert to comma-separated format for storage
        $conditionsStr = !empty($conditions) ? implode(', ', $conditions) : '';
        $vaccinesStr = !empty($vaccines) ? implode(', ', $vaccines) : '';
        
        $updateStmt = $pdo->prepare("
            UPDATE medical_records 
            SET surgical_history = ?, medical_conditions = ?, drug_allergies = ?, food_allergies = ?, maintenance_meds = ?, health_remarks = ?, vaccination_record = ?, updated_at = NOW()
            WHERE id = ?
        ");
        
        $updateStmt->execute([$surgicalHistory, $conditionsStr, $drugAllergies, $foodAllergies, $maintenanceMeds, $healthRemarks, $vaccinesStr, $recordId]);
        
        logActivity($_SESSION['user_id'], 'UPDATE_MEDICAL_RECORD', 'Updated medical record ID: ' . $recordId, $pdo);
        
        // Don't redirect for AJAX requests, just return success
        if (!empty($_SERVER['HTTP_X_REQUESTED_WITH']) && strtolower($_SERVER['HTTP_X_REQUESTED_WITH']) == 'xmlhttprequest') {
            http_response_code(200);
            exit;
        }
    } catch (PDOException $e) {
        error_log($e->getMessage());
        http_response_code(500);
        exit;
    }
}

// Build query
$query = 'SELECT * FROM medical_records WHERE 1=1';
$params = [];

if (!empty($search)) {
    $query .= ' AND (full_name LIKE ? OR student_id LIKE ?)';
    $params[] = "%{$search}%";
    $params[] = "%{$search}%";
}

// Count total records
$countStmt = $pdo->prepare(str_replace('SELECT *', 'SELECT COUNT(*) as total', $query));
$countStmt->execute($params);
$totalRecords = $countStmt->fetch()['total'];

// Get pagination data
$pagination = getPaginationData($totalRecords, $itemsPerPage, $page);

// Get records with pagination
$query .= ' ORDER BY created_at DESC LIMIT ? OFFSET ?';
$params[] = $itemsPerPage;
$params[] = $pagination['offset'];

$stmt = $pdo->prepare($query);
$stmt->execute($params);
$records = $stmt->fetchAll();

$message = getFlashMessage();
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Medical Records - Clinic System</title>
    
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

        .dashboard-link, .help-link {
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

        .dashboard-link:hover, .help-link:hover {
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
            transition: all 0.3s ease;
        }
        
        .logout-btn:hover {
            background: rgba(255, 255, 255, 0.3);
        }
        
        .container {
            max-width: 1200px;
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
        
        .add-btn {
            background: linear-gradient(135deg, #2E6F40 0%, #253D2C 100%);
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            text-decoration: none;
            font-weight: 600;
            transition: all 0.3s ease;
        }
        
        .add-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(102, 126, 234, 0.4);
        }
        
        .add-btn:disabled {
            background: #ccc;
            cursor: not-allowed;
            transform: none;
        }
        
        .search-section {
            background: white;
            padding: 20px;
            border-radius: 8px;
            margin-bottom: 20px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.08);
        }
        
        .search-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 15px;
            margin-bottom: 15px;
        }
        
        .form-group {
            display: flex;
            flex-direction: column;
        }
        
        .form-group label {
            margin-bottom: 5px;
            font-weight: 600;
            color: #333;
        }
        
        .form-group input,
        .form-group select {
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 5px;
            font-size: 14px;
        }
        
        .search-buttons {
            display: flex;
            gap: 10px;
        }
        
        .search-btn,
        .reset-btn {
            padding: 10px 20px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-weight: 600;
            transition: all 0.3s ease;
        }
        
        .search-btn {
            background: #2E6F40;
            color: white;
        }
        
        .search-btn:hover {
            background: #5568d3;
        }
        
        .reset-btn {
            background: #eee;
            color: #333;
        }
        
        .reset-btn:hover {
            background: #ddd;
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
        
        .records-table-container {
            background: white;
            border-radius: 8px;
            overflow: hidden;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.08);
        }
        
        table {
            width: 100%;
            border-collapse: collapse;
        }
        
        th {
            background: #f8f9fa;
            padding: 15px;
            text-align: left;
            font-weight: 600;
            border-bottom: 2px solid #eee;
        }
        
        td {
            padding: 15px;
            border-bottom: 1px solid #eee;
        }
        
        tr:hover {
            background: #f9f9f9;
        }
        
        .status-badge {
            display: inline-block;
            padding: 5px 10px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
        }
        
        .status-active {
            background: #d4edda;
            color: #155724;
        }
        
        .status-archived {
            background: #e2e3e5;
            color: #383d41;
        }
        
        .action-buttons {
            display: flex;
            gap: 10px;
        }
        
        .btn-view,
        .btn-edit,
        .btn-delete {
            padding: 6px 12px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            text-decoration: none;
            font-size: 12px;
            font-weight: 600;
            transition: all 0.3s ease;
        }
        
        .btn-view {
            background: #2E6F40;
            color: white;
        }
        
        .btn-view:hover {
            background: #5568d3;
        }
        
        .btn-edit {
            background: #ffc107;
            color: #333;
        }
        
        .btn-edit:hover {
            background: #ffb300;
        }
        
        .btn-delete {
            background: #dc3545;
            color: white;
        }
        
        .btn-delete:hover {
            background: #c82333;
        }
        
        .pagination {
            display: flex;
            justify-content: center;
            gap: 10px;
            margin-top: 20px;
            padding-bottom: 20px;
        }
        
        .pagination a,
        .pagination span {
            padding: 8px 12px;
            border: 1px solid #ddd;
            border-radius: 5px;
            cursor: pointer;
            text-decoration: none;
            color: #2E6F40;
        }
        
        .pagination a:hover {
            background: #2E6F40;
            color: white;
        }
        
        .pagination .active {
            background: #2E6F40;
            color: white;
        }
        
        .no-records {
            text-align: center;
            padding: 40px;
            color: #999;
        }
        
        /* Checkbox styling */
        input[type="checkbox"] {
            accent-color: #000;
            width: 16px;
            height: 16px;
            cursor: pointer;
        }
        
        /* Mobile responsive */
        @media (max-width: 768px) {
            body {
                margin-left: 0;
            }
        }
    </style>
</head>
<body>
    <!-- Top Navigation -->
    <nav class="navbar">
        <div class="navbar-brand"><i class="fas fa-clipboard-list"></i> Medical Records</div>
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
    
    <!-- Main Content -->
    <div class="container">
        <!-- Message Alert -->
        <?php if ($message): ?>
            <div class="message-alert <?php echo htmlspecialchars($message['type']); ?>">
                <?php echo htmlspecialchars($message['text']); ?>
            </div>
        <?php endif; ?>
        
        <!-- Page Header -->
        <div class="page-header">
            <h1 class="page-title"><i class="fas fa-clipboard-list"></i> Medical Records</h1>
        </div>
        
        <!-- Search Section -->
        <div class="search-section">
            <form method="GET" class="search-form">
                <div class="search-grid">
                    <div class="form-group">
                        <label for="search">Search (Student ID or Name)</label>
                        <input type="text" id="search" name="search" placeholder="Enter student ID or name" value="<?php echo htmlspecialchars($search); ?>">
                    </div>
                </div>
                <div class="search-buttons">
                    <button type="submit" class="search-btn"><i class="fas fa-search"></i> Search</button>
                    <a href="index.php" class="reset-btn"><i class="fas fa-redo"></i> Reset</a>
                </div>
            </form>
        </div>
        
        <!-- Records Display -->
        <?php if (!empty($search)): ?>
            <?php if (count($records) > 0): ?>
                <?php foreach ($records as $record): ?>                    <form id="updateForm<?php echo $record['id']; ?>" method="POST" style="display: none;">
                        <input type="hidden" name="action" value="update_record">
                        <input type="hidden" name="record_id" value="<?php echo $record['id']; ?>">
                        <input type="hidden" name="surgical_history" id="surgicalHistoryInput<?php echo $record['id']; ?>">
                        <div id="conditionsCheckboxes<?php echo $record['id']; ?>"></div>
                        <input type="hidden" name="drug_allergies" id="drugAllergiesInput<?php echo $record['id']; ?>">
                        <input type="hidden" name="food_allergies" id="foodAllergiesInput<?php echo $record['id']; ?>">
                        <input type="hidden" name="maintenance_meds" id="maintenanceMedsInput<?php echo $record['id']; ?>">
                        <input type="hidden" name="health_remarks" id="healthRemarksInput<?php echo $record['id']; ?>">
                        <div id="vaccinesCheckboxes<?php echo $record['id']; ?>"></div>
                    </form>
                                        <!-- Patient Profile Section -->
                    <div class="patient-profile" style="border: 2px solid #333; padding: 20px; margin-bottom: 30px; background: linear-gradient(to right, #f8f9fa 0%, #ffffff 100%); box-shadow: 0 2px 8px rgba(0,0,0,0.08);">
                        <div style="font-weight: 700; font-size: 14px; margin-bottom: 15px; border-bottom: 3px solid #2E6F40; padding-bottom: 10px; color: #253D2C;">Patient Profile</div>
                        
                        <div style="display: grid; grid-template-columns: 1fr 1fr 1fr 1fr; gap: 20px 40px;">
                            <div>
                                <div style="font-size: 13px;">Name: <strong><?php echo htmlspecialchars($record['full_name']); ?></strong></div>
                                <div style="font-size: 13px;">Age: <strong><?php echo htmlspecialchars($record['age'] ?? 'N/A'); ?></strong></div>
                            </div>
                            <div>
                                <div style="font-size: 13px;">Course: <strong><?php echo htmlspecialchars($record['course_grade'] ?? 'N/A'); ?></strong></div>
                                <div style="font-size: 13px;">Sex: <strong><?php echo htmlspecialchars($record['sex'] ?? 'N/A'); ?></strong></div>
                            </div>
                            <div>
                                <div style="font-size: 13px;">Blood Type: <strong><?php echo htmlspecialchars($record['blood_type'] ?? 'N/A'); ?></strong></div>
                            </div>
                            <div>
                                <div style="font-size: 13px;">Emergency Contact: <strong><?php echo htmlspecialchars($record['emergency_contact'] ?? 'N/A'); ?> (<?php echo htmlspecialchars($record['emergency_phone'] ?? '-'); ?>)</strong></div>
                            </div>
                        </div>
                    </div>
                    
                    <!-- Tab Navigation -->
                    <div style="display: flex; gap: 0; margin-bottom: 0; background: #f5f5f5;">
                        <button type="button" class="tab-btn" onclick="switchTab(<?php echo $record['id']; ?>, 'medical')" id="medicalTabBtn<?php echo $record['id']; ?>" style="padding: 14px 25px; background: #2E6F40; color: white; border: 2px solid #333; cursor: pointer; font-weight: 700; font-size: 13px; margin-right: 2px; transition: all 0.3s; box-shadow: inset 0 2px 4px rgba(0,0,0,0.1);">Medical History</button>
                        <button type="button" class="tab-btn" onclick="switchTab(<?php echo $record['id']; ?>, 'documents')" id="documentsTabBtn<?php echo $record['id']; ?>" style="padding: 14px 25px; background: white; color: #333; border: 2px solid #333; cursor: pointer; font-weight: 700; font-size: 13px; transition: all 0.3s;">Documents/Files</button>
                    </div>
                    
                    <!-- Medical History Tab Content -->
                    <div id="medicalTab<?php echo $record['id']; ?>" class="tab-content" style="display: block; padding: 30px; background: linear-gradient(to bottom, #ffffff 0%, #f9fbfd 100%); border: 2px solid #333;" id="medicalHistorySection<?php echo $record['id']; ?>">
                        <div style="display: grid; grid-template-columns: 1fr 1fr 1fr; gap: 30px;">
                        <!-- Section 1: Past Illnesses & History -->
                        <div style="border-radius: 0; padding: 0; background: transparent;">
                            <div style="border-bottom: 3px solid #2E6F40; margin-bottom: 15px; padding-bottom: 10px; font-weight: 700; color: #253D2C; font-size: 13px;">SECTION 1: PAST ILLNESSES & HISTORY</div>
                            
                            <div style="font-weight: 600; margin-bottom: 10px; font-size: 13px;">Medical Conditions:</div>
                            <div style="margin-bottom: 15px;" id="section1Checkboxes<?php echo $record['id']; ?>">
                                <div style="margin-bottom: 8px;"><label><input type="checkbox" value="Asthma" disabled <?php echo (stripos($record['medical_conditions'] ?? '', 'Asthma') !== false) ? 'checked' : ''; ?>> Asthma</label></div>
                                <div style="margin-bottom: 8px;"><label><input type="checkbox" value="Heart Condition" disabled <?php echo (stripos($record['medical_conditions'] ?? '', 'Heart Condition') !== false) ? 'checked' : ''; ?>> Heart Condition</label></div>
                                <div style="margin-bottom: 8px;"><label><input type="checkbox" value="Seizures" disabled <?php echo (stripos($record['medical_conditions'] ?? '', 'Seizures') !== false) ? 'checked' : ''; ?>> Seizures</label></div>
                                <div style="margin-bottom: 8px;"><label><input type="checkbox" value="Chickenpox" disabled <?php echo (stripos($record['medical_conditions'] ?? '', 'Chickenpox') !== false) ? 'checked' : ''; ?>> Chickenpox</label></div>
                                <div style="margin-bottom: 8px;"><label><input type="checkbox" value="Diabetes" disabled <?php echo (stripos($record['medical_conditions'] ?? '', 'Diabetes') !== false) ? 'checked' : ''; ?>> Diabetes</label></div>
                                <div style="margin-bottom: 15px;"><label><input type="checkbox" value="Hypertension" disabled <?php echo (stripos($record['medical_conditions'] ?? '', 'Hypertension') !== false) ? 'checked' : ''; ?>> Hypertension</label></div>
                            </div>
                            
                            <div style="font-weight: 600; margin-bottom: 8px; font-size: 13px;">Surgical History / Hospitalizations:</div>
                            <div style="padding: 10px; border: 1px solid #ddd; background: #fafbfc; border-radius: 3px; font-size: 13px; color: #666;" id="section1History<?php echo $record['id']; ?>">
                                <?php 
                                    $surgery = htmlspecialchars($record['surgical_history'] ?? '');
                                    echo (!empty($surgery)) ? $surgery : '[ None ]';
                                ?>
                            </div>
                        </div>
                        
                        <!-- Section 2: Allergies & Alerts -->
                        <div style="border-radius: 0; padding: 0; background: transparent;">
                            <div style="border-bottom: 3px solid #d4751f; margin-bottom: 15px; padding-bottom: 10px; font-weight: 700; color: #253D2C; font-size: 13px;">SECTION 2: ALLERGIES & ALERTS</div>
                            
                            <div style="font-weight: 600; margin-bottom: 8px; font-size: 13px;">Drug Allergies:</div>
                            <div style="padding: 10px; border: 1px solid #ddd; background: #fafbfc; border-radius: 3px; font-size: 13px; color: #666; margin-bottom: 15px;" id="drugAllergies<?php echo $record['id']; ?>">
                                <?php 
                                    $drugAll = htmlspecialchars($record['drug_allergies'] ?? '');
                                    echo (!empty($drugAll)) ? $drugAll : '[ None ]';
                                ?>
                            </div>
                            
                            <div style="font-weight: 600; margin-bottom: 8px; font-size: 13px;">Food/Environmental Allergies:</div>
                            <div style="padding: 10px; border: 1px solid #ddd; background: #fafbfc; border-radius: 3px; font-size: 13px; color: #666; margin-bottom: 15px;" id="foodAllergies<?php echo $record['id']; ?>">
                                <?php 
                                    $foodAll = htmlspecialchars($record['food_allergies'] ?? '');
                                    echo (!empty($foodAll)) ? $foodAll : '[ None ]';
                                ?>
                            </div>
                            
                            <div style="font-weight: 600; margin-bottom: 8px; font-size: 13px;">Current Medications (Maintenance):</div>
                            <div style="padding: 10px; border: 1px solid #ddd; background: #fafbfc; border-radius: 3px; font-size: 13px; color: #666;" id="maintenanceMeds<?php echo $record['id']; ?>">
                                <?php 
                                    $maintenance = htmlspecialchars($record['maintenance_meds'] ?? '');
                                    echo (!empty($maintenance)) ? $maintenance : '[ None ]';
                                ?>
                            </div>
                        </div>
                        
                        <!-- Section 3: Medical Notes (Staff Only) -->
                        <div style="border-radius: 0; padding: 0; background: transparent;">
                            <div style="border-bottom: 3px solid #d64545; margin-bottom: 15px; padding-bottom: 10px; font-weight: 700; color: #253D2C; font-size: 13px;">SECTION 3: MEDICAL NOTES</div>
                            
                            <div style="font-weight: 600; margin-bottom: 8px; font-size: 13px;">General Health Remarks:</div>
                            <div style="padding: 10px; border: 1px solid #ddd; background: #fafbfc; border-radius: 3px; font-size: 13px; color: #666; margin-bottom: 15px; min-height: 60px;" id="section3Remarks<?php echo $record['id']; ?>">
                                <?php 
                                    $remarks = htmlspecialchars($record['health_remarks'] ?? '');
                                    echo (!empty($remarks)) ? $remarks : '[ None ]';
                                ?>
                            </div>
                            
                            <div style="font-weight: 600; margin-bottom: 10px; font-size: 13px;">Vaccination Status:</div>
                            <div id="section3Vaccines<?php echo $record['id']; ?>">
                                <div style="margin-bottom: 8px;"><label><input type="checkbox" value="Tetanus" disabled <?php echo (stripos($record['vaccination_record'] ?? '', 'Tetanus') !== false) ? 'checked' : ''; ?>> Tetanus</label></div>
                                <div style="margin-bottom: 8px;"><label><input type="checkbox" value="Hep B" disabled <?php echo (stripos($record['vaccination_record'] ?? '', 'Hep B') !== false) ? 'checked' : ''; ?>> Hep B</label></div>
                                <div style="margin-bottom: 0;"><label><input type="checkbox" value="COVID-19 (Fully Vaxxed)" disabled <?php echo (stripos($record['vaccination_record'] ?? '', 'COVID-19') !== false) ? 'checked' : ''; ?>> COVID-19 (Fully Vaxxed)</label></div>
                            </div>
                        </div>
                        </div>
                    </div>
                    <!-- End Medical History Tab -->
                    
                    <!-- Documents/Files Tab Content -->
                    <div id="documentsTab<?php echo $record['id']; ?>" class="tab-content" style="display: none; padding: 60px 30px; background: linear-gradient(to bottom, #ffffff 0%, #f9fbfd 100%); border: 2px solid #333; text-align: center; color: #999;">
                        <i class="fas fa-folder-open" style="font-size: 40px; margin-bottom: 15px; opacity: 0.3;"></i>
                        <p style="font-size: 14px; margin: 0;">No documents uploaded yet.</p>
                    </div>
                    
                    <!-- Action Buttons -->
                    <div style="display: flex; gap: 15px; justify-content: flex-end; padding: 20px 30px; background: linear-gradient(to right, #f5f5f5 0%, #ffffff 100%); border: 2px solid #333; border-top: 2px solid #333;" id="actionButtons<?php echo $record['id']; ?>">
                        <button type="button" class="cancel-btn" id="cancelBtn<?php echo $record['id']; ?>" onclick="cancelUpdate(<?php echo $record['id']; ?>)" style="padding: 10px 25px; font-weight: 700; border: 2px solid #dc3545; background: transparent; color: #dc3545; border-radius: 3px; cursor: pointer; display: none; transition: all 0.3s;">[ CANCEL ]</button>
                        <a href="#" class="update-btn" id="updateBtn<?php echo $record['id']; ?>" style="padding: 10px 25px; font-weight: 700; border: 2px solid #333; background: white; color: #333; border-radius: 3px; text-decoration: none; cursor: pointer; transition: all 0.3s; display: inline-block;">[ UPDATE ]</a>
                        <?php if (hasRole(ROLE_NURSE)): ?>
                            <button type="button" class="save-btn" id="saveBtn<?php echo $record['id']; ?>" onclick="submitUpdate(<?php echo $record['id']; ?>)" style="padding: 10px 25px; font-weight: 700; border: 2px solid #2E6F40; color: white; border-radius: 3px; background: linear-gradient(135deg, #2E6F40 0%, #253D2C 100%); cursor: pointer; transition: all 0.3s;">[ SAVE RECORD ]</button>
                        <?php endif; ?>
                    </div>
                    </div>
                <?php endforeach; ?>
                
                <!-- Pagination -->
                <div class="pagination">
                    <?php for ($i = 1; $i <= $pagination['total_pages']; $i++): ?>
                        <?php if ($i === $page): ?>
                            <span class="active"><?php echo $i; ?></span>
                        <?php else: ?>
                            <a href="?page=<?php echo $i; ?>&search=<?php echo urlencode($search); ?>"><?php echo $i; ?></a>
                        <?php endif; ?>
                    <?php endfor; ?>
                </div>
            <?php else: ?>
                <div class="no-records" style="background: white; border-radius: 8px; box-shadow: 0 2px 10px rgba(0, 0, 0, 0.08); padding: 40px; text-align: center;">
                    <p style="color: #333; margin-bottom: 20px;"><strong>No medical record found for: <?php echo htmlspecialchars($search); ?></strong></p>
                    <?php if (hasRole(ROLE_NURSE)): ?>
                        <button type="button" onclick="openAddModal('<?php echo urlencode($search); ?>')" style="display: inline-block; background: linear-gradient(135deg, #2E6F40 0%, #253D2C 100%); color: white; padding: 12px 30px; border-radius: 5px; border: none; font-weight: 600; cursor: pointer; font-size: 14px; transition: all 0.3s ease;">+ CREATE NEW RECORD FOR THIS STUDENT</button>
                    <?php else: ?>
                        <p style="color: #999;">Please contact a nurse to create a new medical record.</p>
                    <?php endif; ?>
                </div>
            <?php endif; ?>
        <?php else: ?>
            <div style="background: white; border-radius: 8px; box-shadow: 0 2px 10px rgba(0, 0, 0, 0.08); padding: 40px; text-align: center; color: #999;">
                <p>Use the search above to find a student's medical record.</p>
            </div>
        <?php endif; ?>
    </div>
    
    <script>
        // Store original values when page loads
        let originalValues = {};
        
        // Add click handlers to UPDATE buttons
        document.querySelectorAll('.update-btn').forEach(btn => {
            btn.addEventListener('click', function(e) {
                const recordId = this.id.replace('updateBtn', '');
                const cancelBtn = document.getElementById('cancelBtn' + recordId);
                
                if (this.textContent.trim() === '[ UPDATE ]') {
                    e.preventDefault(); // Prevent navigation
                    
                    // Store original values
                    const section1History = document.getElementById('section1History' + recordId);
                    const drugAllergies = document.getElementById('drugAllergies' + recordId);
                    const foodAllergies = document.getElementById('foodAllergies' + recordId);
                    const maintenanceMeds = document.getElementById('maintenanceMeds' + recordId);
                    const section3Remarks = document.getElementById('section3Remarks' + recordId);
                    
                    // Store checkbox states
                    const checkedConditions = [];
                    const checkedVaccines = [];
                    
                    const section1Checkboxes = document.getElementById('section1Checkboxes' + recordId);
                    if (section1Checkboxes) {
                        section1Checkboxes.querySelectorAll('input[type="checkbox"]').forEach(checkbox => {
                            if (checkbox.checked) checkedConditions.push(checkbox.value);
                        });
                    }
                    
                    const section3Vaccines = document.getElementById('section3Vaccines' + recordId);
                    if (section3Vaccines) {
                        section3Vaccines.querySelectorAll('input[type="checkbox"]').forEach(checkbox => {
                            if (checkbox.checked) checkedVaccines.push(checkbox.value);
                        });
                    }
                    
                    originalValues[recordId] = {
                        surgicalHistory: section1History.textContent,
                        drugAllergies: drugAllergies.textContent,
                        foodAllergies: foodAllergies.textContent,
                        maintenanceMeds: maintenanceMeds.textContent,
                        healthRemarks: section3Remarks.textContent,
                        conditions: checkedConditions,
                        vaccines: checkedVaccines
                    };
                    
                    // Make sections editable
                    makeEditable(recordId);
                    
                    this.style.display = 'none';
                    cancelBtn.style.display = 'inline-block';
                }
            });
        });
        
        function makeEditable(recordId) {
            try {
                // Section 1 - Surgical History
                const section1History = document.getElementById('section1History' + recordId);
                if (section1History) {
                    const historyText = section1History.innerHTML.replace(/<[^>]*>/g, '').trim();
                    section1History.innerHTML = `<textarea id="surgicalHistoryTextarea${recordId}" style="width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 3px; font-family: inherit; min-height: 80px;">${historyText}</textarea>`;
                }
                
                // Section 2 - Drug Allergies
                const drugAllergies = document.getElementById('drugAllergies' + recordId);
                if (drugAllergies) {
                    const drugText = drugAllergies.innerHTML.replace(/<[^>]*>/g, '').trim();
                    drugAllergies.innerHTML = `<textarea id="drugAllergiesTextarea${recordId}" style="width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 3px; font-family: inherit; min-height: 60px;">${drugText}</textarea>`;
                }
                
                // Section 2 - Food Allergies
                const foodAllergies = document.getElementById('foodAllergies' + recordId);
                if (foodAllergies) {
                    const foodText = foodAllergies.innerHTML.replace(/<[^>]*>/g, '').trim();
                    foodAllergies.innerHTML = `<textarea id="foodAllergiesTextarea${recordId}" style="width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 3px; font-family: inherit; min-height: 60px;">${foodText}</textarea>`;
                }
                
                // Section 2 - Maintenance Meds
                const maintenanceMeds = document.getElementById('maintenanceMeds' + recordId);
                if (maintenanceMeds) {
                    const medsText = maintenanceMeds.innerHTML.replace(/<[^>]*>/g, '').trim();
                    maintenanceMeds.innerHTML = `<textarea id="maintenanceMedsTextarea${recordId}" style="width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 3px; font-family: inherit; min-height: 60px;">${medsText}</textarea>`;
                }
                
                // Section 3 - Remarks
                const section3Remarks = document.getElementById('section3Remarks' + recordId);
                if (section3Remarks) {
                    const remarksText = section3Remarks.innerHTML.replace(/<[^>]*>/g, '').trim();
                    section3Remarks.innerHTML = `<textarea id="healthRemarksTextarea${recordId}" style="width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 3px; font-family: inherit; min-height: 80px;">${remarksText}</textarea>`;
                }
                
                // Enable checkboxes in Section 1
                const section1Checkboxes = document.getElementById('section1Checkboxes' + recordId);
                if (section1Checkboxes) {
                    section1Checkboxes.querySelectorAll('input[type="checkbox"]').forEach(checkbox => {
                        checkbox.disabled = false;
                    });
                }
                
                // Enable checkboxes in Section 3
                const section3Vaccines = document.getElementById('section3Vaccines' + recordId);
                if (section3Vaccines) {
                    section3Vaccines.querySelectorAll('input[type="checkbox"]').forEach(checkbox => {
                        checkbox.disabled = false;
                    });
                }
                
                console.log('makeEditable completed successfully');
            } catch (error) {
                alert('Error making form editable. Please refresh and try again.');
            }
        }
        
        function cancelUpdate(recordId) {
            // Restore original values
            const section1History = document.getElementById('section1History' + recordId);
            const drugAllergies = document.getElementById('drugAllergies' + recordId);
            const foodAllergies = document.getElementById('foodAllergies' + recordId);
            const maintenanceMeds = document.getElementById('maintenanceMeds' + recordId);
            const section3Remarks = document.getElementById('section3Remarks' + recordId);
            
            // Restore textarea values
            section1History.innerHTML = `<div style="padding: 10px; border: 1px solid #ddd; background: #fafbfc; border-radius: 3px; font-size: 13px; color: #666;">${originalValues[recordId].surgicalHistory || '[ None ]'}</div>`;
            drugAllergies.innerHTML = `<div style="padding: 10px; border: 1px solid #ddd; background: #fafbfc; border-radius: 3px; font-size: 13px; color: #666;">${originalValues[recordId].drugAllergies || '[ None ]'}</div>`;
            foodAllergies.innerHTML = `<div style="padding: 10px; border: 1px solid #ddd; background: #fafbfc; border-radius: 3px; font-size: 13px; color: #666;">${originalValues[recordId].foodAllergies || '[ None ]'}</div>`;
            maintenanceMeds.innerHTML = `<div style="padding: 10px; border: 1px solid #ddd; background: #fafbfc; border-radius: 3px; font-size: 13px; color: #666;">${originalValues[recordId].maintenanceMeds || '[ None ]'}</div>`;
            section3Remarks.innerHTML = `<div style="padding: 10px; border: 1px solid #ddd; background: #fafbfc; border-radius: 3px; font-size: 13px; color: #666; min-height: 60px;">${originalValues[recordId].healthRemarks || '[ None ]'}</div>`;
            
            // Restore checkbox states for conditions
            const section1Checkboxes = document.getElementById('section1Checkboxes' + recordId);
            if (section1Checkboxes) {
                section1Checkboxes.querySelectorAll('input[type="checkbox"]').forEach(checkbox => {
                    checkbox.checked = originalValues[recordId].conditions.includes(checkbox.value);
                    checkbox.disabled = true;
                });
            }
            
            // Restore checkbox states for vaccines
            const section3Vaccines = document.getElementById('section3Vaccines' + recordId);
            if (section3Vaccines) {
                section3Vaccines.querySelectorAll('input[type="checkbox"]').forEach(checkbox => {
                    checkbox.checked = originalValues[recordId].vaccines.includes(checkbox.value);
                    checkbox.disabled = true;
                });
            }
            
            // Hide CANCEL button and show UPDATE button
            const updateBtn = document.getElementById('updateBtn' + recordId);
            const cancelBtn = document.getElementById('cancelBtn' + recordId);
            
            cancelBtn.style.display = 'none';
            updateBtn.style.display = 'inline-block';
        }
        
        function submitUpdate(recordId) {
            // Collect data from textareas
            const surgicalHistoryTextarea = document.getElementById('surgicalHistoryTextarea' + recordId);
            const drugAllergiesTextarea = document.getElementById('drugAllergiesTextarea' + recordId);
            const foodAllergiesTextarea = document.getElementById('foodAllergiesTextarea' + recordId);
            const maintenanceMedsTextarea = document.getElementById('maintenanceMedsTextarea' + recordId);
            const healthRemarksTextarea = document.getElementById('healthRemarksTextarea' + recordId);
            
            // Set hidden input values
            document.getElementById('surgicalHistoryInput' + recordId).value = surgicalHistoryTextarea ? surgicalHistoryTextarea.value : '';
            document.getElementById('drugAllergiesInput' + recordId).value = drugAllergiesTextarea ? drugAllergiesTextarea.value : '';
            document.getElementById('foodAllergiesInput' + recordId).value = foodAllergiesTextarea ? foodAllergiesTextarea.value : '';
            document.getElementById('maintenanceMedsInput' + recordId).value = maintenanceMedsTextarea ? maintenanceMedsTextarea.value : '';
            document.getElementById('healthRemarksInput' + recordId).value = healthRemarksTextarea ? healthRemarksTextarea.value : '';
            
            // Collect checked conditions
            const section1Checkboxes = document.getElementById('section1Checkboxes' + recordId);
            const conditionsForm = document.getElementById('conditionsCheckboxes' + recordId);
            if (conditionsForm) {
                conditionsForm.innerHTML = '';
                if (section1Checkboxes) {
                    section1Checkboxes.querySelectorAll('input[type="checkbox"]').forEach(checkbox => {
                        if (checkbox.checked) {
                            const input = document.createElement('input');
                            input.type = 'hidden';
                            input.name = 'conditions[]';
                            input.value = checkbox.value;
                            conditionsForm.appendChild(input);
                        }
                    });
                }
            }
            
            // Collect checked vaccines
            const section3Vaccines = document.getElementById('section3Vaccines' + recordId);
            const vaccinesForm = document.getElementById('vaccinesCheckboxes' + recordId);
            vaccinesForm.innerHTML = '';
            
            if (section3Vaccines) {
                section3Vaccines.querySelectorAll('input[type="checkbox"]').forEach(checkbox => {
                    if (checkbox.checked) {
                        const input = document.createElement('input');
                        input.type = 'hidden';
                        input.name = 'vaccines[]';
                        input.value = checkbox.value;
                        vaccinesForm.appendChild(input);
                    }
                });
            }
            
            // Use AJAX to submit and update without page reload
            const formData = new FormData(document.getElementById('updateForm' + recordId));
            
            fetch('<?php echo $_SERVER['PHP_SELF']; ?>', {
                method: 'POST',
                body: formData,
                headers: {
                    'X-Requested-With': 'XMLHttpRequest'
                }
            })
            .then(response => {
                if (response.ok) {
                    updateDisplay(recordId);
                }
            })
            .catch(error => {
                console.error('Error updating record:', error);
                alert('Error updating record. Please try again.');
            });
        }
        
        function updateDisplay(recordId) {
            // Get the new values from textareas
            const surgicalHistoryTextarea = document.getElementById('surgicalHistoryTextarea' + recordId);
            const drugAllergiesTextarea = document.getElementById('drugAllergiesTextarea' + recordId);
            const foodAllergiesTextarea = document.getElementById('foodAllergiesTextarea' + recordId);
            const maintenanceMedsTextarea = document.getElementById('maintenanceMedsTextarea' + recordId);
            const healthRemarksTextarea = document.getElementById('healthRemarksTextarea' + recordId);
            
            const newSurgicalHistory = surgicalHistoryTextarea ? surgicalHistoryTextarea.value : '';
            const newDrugAllergies = drugAllergiesTextarea ? drugAllergiesTextarea.value : '';
            const newFoodAllergies = foodAllergiesTextarea ? foodAllergiesTextarea.value : '';
            const newMaintenanceMeds = maintenanceMedsTextarea ? maintenanceMedsTextarea.value : '';
            const newHealthRemarks = healthRemarksTextarea ? healthRemarksTextarea.value : '';
            
            // Update Section 1 - Surgical History
            document.getElementById('section1History' + recordId).innerHTML = `<div style="padding: 10px; border: 1px solid #ddd; background: #fafbfc; border-radius: 3px; font-size: 13px; color: #666;">${newSurgicalHistory || '[ None ]'}</div>`;
            
            // Update Section 2 - Drug Allergies
            document.getElementById('drugAllergies' + recordId).innerHTML = `<div style="padding: 10px; border: 1px solid #ddd; background: #fafbfc; border-radius: 3px; font-size: 13px; color: #666;">${newDrugAllergies || '[ None ]'}</div>`;
            
            // Update Section 2 - Food Allergies
            document.getElementById('foodAllergies' + recordId).innerHTML = `<div style="padding: 10px; border: 1px solid #ddd; background: #fafbfc; border-radius: 3px; font-size: 13px; color: #666;">${newFoodAllergies || '[ None ]'}</div>`;
            
            // Update Section 2 - Maintenance Meds
            document.getElementById('maintenanceMeds' + recordId).innerHTML = `<div style="padding: 10px; border: 1px solid #ddd; background: #fafbfc; border-radius: 3px; font-size: 13px; color: #666;">${newMaintenanceMeds || '[ None ]'}</div>`;
            
            // Update Section 3 - Health Remarks
            document.getElementById('section3Remarks' + recordId).innerHTML = `<div style="padding: 10px; border: 1px solid #ddd; background: #fafbfc; border-radius: 3px; font-size: 13px; color: #666; min-height: 60px;">${newHealthRemarks || '[ None ]'}</div>`;
            
            // Get current checkbox states and keep them
            const section1Checkboxes = document.getElementById('section1Checkboxes' + recordId);
            const section3Vaccines = document.getElementById('section3Vaccines' + recordId);
            
            // Disable checkboxes again but keep their checked state
            section1Checkboxes.querySelectorAll('input[type="checkbox"]').forEach(checkbox => {
                checkbox.disabled = true;
            });
            
            section3Vaccines.querySelectorAll('input[type="checkbox"]').forEach(checkbox => {
                checkbox.disabled = true;
            });
            
            // Toggle buttons back
            document.getElementById('updateBtn' + recordId).style.display = 'inline-block';
            document.getElementById('cancelBtn' + recordId).style.display = 'none';
            
            // Show success message
            showSuccessMessage(recordId);
        }
        
        function showSuccessMessage(recordId) {
            const actionButtons = document.getElementById('actionButtons' + recordId);
            const successMsg = document.createElement('div');
            successMsg.style.cssText = 'padding: 12px 20px; background: #d4edda; color: #155724; border-radius: 5px; margin-bottom: 20px; font-weight: 600; text-align: center;';
            successMsg.textContent = '✓ Medical record updated successfully!';
            
            actionButtons.parentNode.insertBefore(successMsg, actionButtons);
            
            // Remove message after 3 seconds
            setTimeout(() => {
                successMsg.remove();
            }, 3000);
        }
        
        function switchTab(recordId, tabName) {
            // Hide all tabs for this record
            document.getElementById('medicalTab' + recordId).style.display = 'none';
            document.getElementById('documentsTab' + recordId).style.display = 'none';
            
            // Reset button styles
            document.getElementById('medicalTabBtn' + recordId).style.background = 'white';
            document.getElementById('medicalTabBtn' + recordId).style.color = '#333';
            document.getElementById('documentsTabBtn' + recordId).style.background = 'white';
            document.getElementById('documentsTabBtn' + recordId).style.color = '#333';
            
            // Show selected tab
            if (tabName === 'medical') {
                document.getElementById('medicalTab' + recordId).style.display = 'block';
                document.getElementById('medicalTabBtn' + recordId).style.background = '#333';
                document.getElementById('medicalTabBtn' + recordId).style.color = 'white';
            } else if (tabName === 'documents') {
                document.getElementById('documentsTab' + recordId).style.display = 'block';
                document.getElementById('documentsTabBtn' + recordId).style.background = '#333';
                document.getElementById('documentsTabBtn' + recordId).style.color = 'white';
            }
        }

        // User dropdown toggle
        function toggleUserDropdown(event) {
            event.preventDefault();
            const menu = document.getElementById('userDropdown');
            menu.classList.toggle('open');
        }

        // Close dropdown when clicking outside
        document.addEventListener('click', function(event) {
            const userInfo = document.querySelector('.user-info');
            if (userInfo && !userInfo.contains(event.target)) {
                const menu = document.getElementById('userDropdown');
                if (menu) {
                    menu.classList.remove('open');
                }
            }
        });

        // Smooth Modal Popup
        function openAddModal(studentId) {
            const modal = document.getElementById('addRecordModal');
            const iframe = document.getElementById('addRecordIframe');
            
            // Set iframe source to add.php with student_id parameter
            iframe.src = 'add.php?student_id=' + studentId + '&iframe=1';
            
            // Show modal with animation
            modal.style.display = 'flex';
            setTimeout(() => modal.classList.add('active'), 10);
        }

        function closeAddModal() {
            const modal = document.getElementById('addRecordModal');
            modal.classList.remove('active');
            setTimeout(() => {
                modal.style.display = 'none';
                document.getElementById('addRecordIframe').src = '';
            }, 300);
        }

        // Close modal when clicking outside
        document.getElementById('addRecordModal').addEventListener('click', function(e) {
            if (e.target === this) {
                closeAddModal();
            }
        });
    </script>

    <!-- Smooth Modal Popup -->
    <div id="addRecordModal" class="smooth-modal">
        <div class="smooth-modal-content">
            <button class="modal-close-x" onclick="closeAddModal()"><i class="fas fa-times"></i></button>
            <iframe id="addRecordIframe" class="modal-iframe" frameborder="0"></iframe>
        </div>
    </div>

    <style>
        .smooth-modal {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0, 0, 0, 0);
            display: none;
            align-items: center;
            justify-content: center;
            z-index: 2000;
            transition: background 0.3s ease;
        }

        .smooth-modal.active {
            background: rgba(0, 0, 0, 0.6);
        }

        .smooth-modal-content {
            background: white;
            border-radius: 8px;
            width: 90%;
            max-width: 900px;
            height: 85vh;
            max-height: 85vh;
            position: relative;
            box-shadow: 0 10px 40px rgba(0, 0, 0, 0.2);
            animation: slideUpSmooth 0.3s cubic-bezier(0.34, 1.56, 0.64, 1);
            overflow: hidden;
        }

        .smooth-modal.active .smooth-modal-content {
            animation: slideUpSmooth 0.3s cubic-bezier(0.34, 1.56, 0.64, 1);
        }

        @keyframes slideUpSmooth {
            from {
                transform: translateY(50px) scale(0.95);
                opacity: 0;
            }
            to {
                transform: translateY(0) scale(1);
                opacity: 1;
            }
        }

        .modal-close-x {
            position: absolute;
            top: 15px;
            right: 15px;
            background: rgba(46, 111, 64, 0.9);
            color: white;
            border: none;
            width: 40px;
            height: 40px;
            border-radius: 50%;
            font-size: 20px;
            cursor: pointer;
            z-index: 2001;
            display: flex;
            align-items: center;
            justify-content: center;
            transition: all 0.2s ease;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.15);
        }

        .modal-close-x:hover {
            background: rgba(46, 111, 64, 1);
            transform: scale(1.1);
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.25);
        }

        .modal-iframe {
            width: 100%;
            height: 100%;
            border: none;
        }

        @media (max-width: 768px) {
            .smooth-modal-content {
                width: 95%;
                height: 90vh;
            }
        }
    </style>
</body>
</html>

