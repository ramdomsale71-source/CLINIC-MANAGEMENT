<?php
/**
 * Module 1: View Medical Record Details
 * Accessible by Nurse (Creator) and Doctor (View Only)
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

// Fetch consultations related to this student
try {
    $consultStmt = $pdo->prepare('
        SELECT c.*, u.full_name as created_by_name 
        FROM consultations c 
        LEFT JOIN users u ON c.created_by = u.id 
        WHERE c.student_id = ? 
        ORDER BY c.visit_date DESC 
        LIMIT 10
    ');
    $consultStmt->execute([$record['student_id']]);
    $consultations = $consultStmt->fetchAll();
} catch (PDOException $e) {
    $consultations = [];
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>View Medical Record - Clinic System</title>
    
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
            gap: 15px;
            align-items: center;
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
            transition: all 0.3s ease;
        }
        
        .logout-btn:hover {
            background: rgba(255, 255, 255, 0.3);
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
            display: inline-block;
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
            margin: 20px 0 30px 0;
            color: #333;
        }
        
        .patient-profile {
            background: white;
            border-left: 5px solid #2E6F40;
            padding: 25px;
            margin-bottom: 30px;
            border-radius: 8px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);
        }
        
        .profile-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
        }
        
        .profile-item {
            display: flex;
            flex-direction: column;
        }
        
        .profile-label {
            font-weight: 600;
            color: #666;
            font-size: 12px;
            text-transform: uppercase;
            margin-bottom: 5px;
            letter-spacing: 0.5px;
        }
        
        .profile-value {
            font-size: 16px;
            color: #333;
            word-break: break-word;
        }
        
        .section-box {
            background: white;
            border-radius: 8px;
            padding: 25px;
            margin-bottom: 25px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);
            border-top: 4px solid #2E6F40;
        }
        
        .section-title {
            font-weight: 700;
            margin-bottom: 20px;
            font-size: 14px;
            color: #333;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            padding-bottom: 12px;
            border-bottom: 2px solid #f0f0f0;
        }
        
        .form-group {
            display: flex;
            flex-direction: column;
            margin-bottom: 15px;
        }
        
        .form-group:last-child {
            margin-bottom: 0;
        }
        
        .form-group label {
            font-weight: 600;
            margin-bottom: 8px;
            font-size: 13px;
            color: #333;
        }
        
        .form-group textarea {
            padding: 12px;
            border: 1px solid #ddd;
            border-radius: 5px;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            font-size: 13px;
            resize: vertical;
            min-height: 100px;
            background: #fafbfc;
            transition: border-color 0.3s ease, box-shadow 0.3s ease;
        }
        
        .form-group textarea:focus {
            outline: none;
            border-color: #2E6F40;
            box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
            background: white;
        }
        
        .tab-navigation {
            display: flex;
            gap: 0;
            margin-bottom: 25px;
            border-bottom: 2px solid #e0e0e0;
        }
        
        .tab-btn {
            padding: 12px 20px;
            background: transparent;
            border: none;
            cursor: pointer;
            font-weight: 600;
            font-size: 14px;
            color: #999;
            border-bottom: 3px solid transparent;
            transition: all 0.3s ease;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }
        
        .tab-btn.active {
            color: #2E6F40;
            border-bottom-color: #2E6F40;
        }
        
        .tab-btn:hover {
            color: #2E6F40;
        }
        
        .tab-content {
            display: none;
        }
        
        .tab-content.active {
            display: block;
        }
        
        .status-badge {
            display: inline-block;
            padding: 6px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
            width: fit-content;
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
            gap: 15px;
            justify-content: flex-end;
            padding: 20px 0;
            margin-top: 30px;
        }
        
        .btn {
            padding: 10px 24px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            text-decoration: none;
            font-weight: 600;
            font-size: 13px;
            transition: all 0.3s ease;
        }
        
        .btn-cancel {
            background: #eee;
            color: #333;
        }
        
        .btn-cancel:hover {
            background: #ddd;
        }
        
        .btn-edit {
            background: linear-gradient(135deg, #2E6F40 0%, #253D2C 100%);
            color: white;
            box-shadow: 0 2px 8px rgba(102, 126, 234, 0.3);
        }
        
        .btn-edit:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(102, 126, 234, 0.4);
        }
        
        .consultation-list {
            margin-top: 15px;
        }
        
        .consultation-item {
            background: #f9fafb;
            padding: 15px;
            border-left: 4px solid #2E6F40;
            margin-bottom: 12px;
            border-radius: 4px;
            transition: all 0.3s ease;
        }
        
        .consultation-item:hover {
            box-shadow: 0 2px 6px rgba(0, 0, 0, 0.08);
        }
        
        .consultation-date {
            font-weight: 600;
            color: #2E6F40;
            margin-bottom: 5px;
            font-size: 13px;
        }
        
        .consultation-reason {
            color: #555;
            margin-bottom: 5px;
            font-size: 13px;
        }
        
        .consultation-provider {
            font-size: 12px;
            color: #999;
        }
    </style>
</head>
<body>
    <!-- Sidebar Navigation -->
    
    <!-- Navigation -->
    <nav class="navbar">
        <div class="navbar-brand"><i class="fas fa-clipboard-list"></i> Medical Records</div>
        <div class="navbar-right">
            <a href="../../auth/logout.php" class="logout-btn">Logout</a>
        </div>
    </nav>
    
    <div style="padding: 15px 30px; border-bottom: 1px solid #e0e0e0; background: #f9fafb;">
        <a href="../../dashboard.php" style="color: #2E6F40; text-decoration: none; font-weight: 600;">← Back to Main Dashboard</a>
    </div>
    
    <!-- Main Content -->
    <div class="container">
        <a href="index.php" class="back-link">← Back to Records</a>
        
        <!-- Tab Navigation -->
        <div class="tab-navigation">
            <button class="tab-btn active" onclick="showTab('medical-history')">Medical History</button>
            <button class="tab-btn" onclick="showTab('documents')">Documents/Files</button>
        </div>
        
        <!-- Patient Profile Section -->
        <div class="patient-profile" style="border: 2px solid #333; padding: 20px; margin-bottom: 30px; background: white;">
            <div style="font-weight: 700; font-size: 14px; margin-bottom: 15px; border-bottom: 2px solid #333; padding-bottom: 10px;">Patient Profile</div>
            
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
        
        <!-- Medical History Section -->
        <div id="medical-history" class="tab-content active">
            <div style="display: grid; grid-template-columns: 1fr 1fr 1fr; gap: 20px;">
                <!-- Section 1: Past Illnesses & History -->
                <div class="section-box" style="border: 1px solid #333; border-radius: 0;">
                    <div class="section-title" style="border-bottom: 1px solid #333; margin-bottom: 15px;">SECTION 1: PAST ILLNESSES & HISTORY</div>
                    
                    <div style="font-weight: 600; margin-bottom: 10px; font-size: 13px;">Medical Conditions:</div>
                    <div style="margin-bottom: 15px;">
                        <div style="margin-bottom: 8px;"><label><input type="checkbox" disabled <?php echo (stripos($record['medical_history'] ?? '', 'Asthma') !== false) ? 'checked' : ''; ?>> Asthma</label></div>
                        <div style="margin-bottom: 8px;"><label><input type="checkbox" disabled <?php echo (stripos($record['medical_history'] ?? '', 'Heart Condition') !== false) ? 'checked' : ''; ?>> Heart Condition</label></div>
                        <div style="margin-bottom: 8px;"><label><input type="checkbox" disabled <?php echo (stripos($record['medical_history'] ?? '', 'Seizures') !== false) ? 'checked' : ''; ?>> Seizures</label></div>
                        <div style="margin-bottom: 8px;"><label><input type="checkbox" disabled <?php echo (stripos($record['medical_history'] ?? '', 'Chickenpox') !== false) ? 'checked' : ''; ?>> Chickenpox</label></div>
                        <div style="margin-bottom: 8px;"><label><input type="checkbox" disabled <?php echo (stripos($record['medical_history'] ?? '', 'Diabetes') !== false) ? 'checked' : ''; ?>> Diabetes</label></div>
                        <div style="margin-bottom: 15px;"><label><input type="checkbox" disabled <?php echo (stripos($record['medical_history'] ?? '', 'Hypertension') !== false) ? 'checked' : ''; ?>> Hypertension</label></div>
                    </div>
                    
                    <div style="font-weight: 600; margin-bottom: 8px; font-size: 13px;">Surgical History / Hospitalizations:</div>
                    <div style="padding: 10px; border: 1px solid #ddd; background: #fafbfc; border-radius: 3px; font-size: 13px; color: #666;">
                        <?php 
                            $note = htmlspecialchars($record['medical_history'] ?? '');
                            if (empty($note) || trim($note) === '') {
                                echo '[ None ]';
                            } else {
                                echo $note;
                            }
                        ?>
                    </div>
                </div>
                
                <!-- Section 2: Allergies & Alerts -->
                <div class="section-box" style="border: 1px solid #333; border-radius: 0;">
                    <div class="section-title" style="border-bottom: 1px solid #333; margin-bottom: 15px;">SECTION 2: ALLERGIES & ALERTS</div>
                    
                    <div style="font-weight: 600; margin-bottom: 8px; font-size: 13px;">Drug Allergies:</div>
                    <div style="padding: 10px; border: 1px solid #ddd; background: #fafbfc; border-radius: 3px; font-size: 13px; color: #666; margin-bottom: 15px;">
                        <?php 
                            $allergies = htmlspecialchars($record['allergies'] ?? '');
                            if (empty($allergies) || trim($allergies) === '') {
                                echo '[ None ]';
                            } else {
                                echo $allergies;
                            }
                        ?>
                    </div>
                    
                    <div style="font-weight: 600; margin-bottom: 8px; font-size: 13px;">Food/Environmental Allergies:</div>
                    <div style="padding: 10px; border: 1px solid #ddd; background: #fafbfc; border-radius: 3px; font-size: 13px; color: #666; margin-bottom: 15px;">
                        [ Peanuts, Dust Mites ]
                    </div>
                    
                    <div style="font-weight: 600; margin-bottom: 8px; font-size: 13px;">Current Medications (Maintenance):</div>
                    <div style="padding: 10px; border: 1px solid #ddd; background: #fafbfc; border-radius: 3px; font-size: 13px; color: #666;">
                        [ None ]
                    </div>
                </div>
                
                <!-- Section 3: Medical Notes (Staff Only) -->
                <div class="section-box" style="border: 1px solid #333; border-radius: 0;">
                    <div class="section-title" style="border-bottom: 1px solid #333; margin-bottom: 15px;">SECTION 3: MEDICAL NOTES (Staff Only)</div>
                    
                    <div style="font-weight: 600; margin-bottom: 8px; font-size: 13px;">General Health Remarks:</div>
                    <div style="padding: 10px; border: 1px solid #ddd; background: #fafbfc; border-radius: 3px; font-size: 13px; color: #666; margin-bottom: 15px; min-height: 60px;">
                        [ Student wears corrective lenses. History of mild asthma triggered by exhaustion. ]
                    </div>
                    
                    <div style="font-weight: 600; margin-bottom: 10px; font-size: 13px;">Vaccination Status:</div>
                    <div>
                        <div style="margin-bottom: 8px;"><label><input type="checkbox" disabled checked> Tetanus</label></div>
                        <div style="margin-bottom: 8px;"><label><input type="checkbox" disabled checked> Hep B</label></div>
                        <div style="margin-bottom: 0;"><label><input type="checkbox" disabled checked> COVID-19 (Fully Vaxxed)</label></div>
                    </div>
                </div>
            </div>
        </div>
        
        <!-- Documents/Files Section -->
        <div id="documents" class="tab-content">
            <div class="section-box">
                <div class="section-title"><i class="fas fa-file"></i> DOCUMENTS & FILES</div>
                <p style="color: #999; text-align: center; padding: 40px 20px;">No documents attached yet.</p>
            </div>
        </div>
        
        <!-- Action Buttons -->
        <div style="display: flex; gap: 15px; justify-content: flex-end; padding: 30px 0; margin-top: 30px;">
            <a href="index.php" class="btn btn-cancel" style="padding: 10px 30px; font-weight: 700; border: 2px solid #333;">[ CANCEL ]</a>
            <?php if (hasRole(ROLE_NURSE)): ?>
                <a href="edit.php?id=<?php echo $record['id']; ?>" class="btn btn-edit" style="padding: 10px 30px; font-weight: 700; border: 2px solid #333;">[ SAVE RECORD ]</a>
            <?php endif; ?>
        </div>
    </div>
    
    <script>
        function showTab(tab) {
            // Hide all tabs
            document.querySelectorAll('.tab-content').forEach(el => el.classList.remove('active'));
            document.querySelectorAll('.tab-btn').forEach(el => el.classList.remove('active'));
            
            // Show selected tab
            if (tab === 'medical-history') {
                document.getElementById('medical-history').classList.add('active');
                event.target.classList.add('active');
            } else if (tab === 'documents') {
                document.getElementById('documents').classList.add('active');
                event.target.classList.add('active');
            }
        }
    </script>
</body>
</html>

