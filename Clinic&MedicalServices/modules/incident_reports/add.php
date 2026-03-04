<?php
/**
 * Incident Report Module
 * Report and track health incidents and accidents
 */

session_start();
require_once '../../config/database.php';
require_once '../../config/constants.php';
require_once '../../includes/functions.php';

checkRoleAccess([ROLE_NURSE, ROLE_DOCTOR]);

$message = getFlashMessage();

// Handle form submission
if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['action']) && $_POST['action'] === 'submit') {
    $dateOfIncident = sanitize($_POST['date_of_incident'] ?? '');
    $timeOfIncident = sanitize($_POST['time_of_incident'] ?? '');
    $locationOfIncident = sanitize($_POST['location_of_incident'] ?? '');
    $reportedByWitness = sanitize($_POST['reported_by_witness'] ?? '');
    
    // Student info
    $studentName = sanitize($_POST['student_name'] ?? '');
    $studentId = sanitize($_POST['student_id'] ?? '');
    $natureOfInjury = sanitize($_POST['nature_of_injury'] ?? '');
    $narrative = sanitize($_POST['narrative'] ?? '');
    
    // Emergency response
    $firstAidApplied = isset($_POST['action_first_aid']) ? 1 : 0;
    $sentToHospital = isset($_POST['action_hospital']) ? 1 : 0;
    $parentsNotified = isset($_POST['action_parents']) ? 1 : 0;
    $outcome = sanitize($_POST['outcome'] ?? '');
    
    // Validation
    $errors = [];
    if (empty($dateOfIncident)) $errors[] = 'Date of incident is required';
    if (empty($timeOfIncident)) $errors[] = 'Time of incident is required';
    if (empty($locationOfIncident)) $errors[] = 'Location is required';
    if (empty($studentName)) $errors[] = 'Student name is required';
    if (empty($natureOfInjury)) $errors[] = 'Nature of injury is required';
    if (empty($narrative)) $errors[] = 'Incident description is required';
    if (empty($outcome)) $errors[] = 'Outcome/Disposition is required';
    
    if (empty($errors)) {
        try {
            // Insert incident report
            $stmt = $pdo->prepare("
                INSERT INTO incident_reports 
                (date_of_incident, time_of_incident, location, reported_by_witness, 
                 student_name, student_id, nature_of_injury, narrative,
                 first_aid_applied, sent_to_hospital, parents_notified, outcome, filed_by)
                VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
            ");
            
            $result = $stmt->execute([
                $dateOfIncident,
                $timeOfIncident,
                $locationOfIncident,
                $reportedByWitness,
                $studentName,
                $studentId,
                $natureOfInjury,
                $narrative,
                $firstAidApplied,
                $sentToHospital,
                $parentsNotified,
                $outcome,
                $_SESSION['user_id']
            ]);
            
            if ($result) {
                $incidentId = $pdo->lastInsertId();
                logActivity($_SESSION['user_id'], 'REPORT_INCIDENT', 'Reported incident for student: ' . $studentName, $pdo);
                
                // If loaded in iframe, close modal and refresh parent page
                if (isset($_GET['iframe']) && $_GET['iframe'] === '1') {
                    echo "<script>
                        parent.closeAddReportModal();
                        parent.location.reload();
                    </script>";
                    exit;
                }
                
                redirectWithMessage('index.php', '<i class="fas fa-check-circle"></i> Incident report submitted successfully! New record added.', 'success');
            }
        } catch (PDOException $e) {
            $errors[] = 'Database error: ' . $e->getMessage();
        }
    }
}

// Check if loaded in iframe
$isIframe = isset($_GET['iframe']) && $_GET['iframe'] === '1';
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Health Incident & Accident Report - Clinic System</title>
    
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
            background: linear-gradient(135deg, #2E6F40 0%, #253D2C 100%);
            padding: 15px 30px;
            color: white;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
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
        
        .navbar-right a {
            color: white;
            text-decoration: none;
            cursor: pointer;
            font-weight: 600;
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
        
        .error-message {
            background: #f8d7da;
            color: #721c24;
            padding: 15px;
            border-radius: 5px;
            margin-bottom: 20px;
            border-left: 4px solid #f5c6cb;
        }
        
        .error-list {
            list-style: none;
            margin-left: 10px;
        }
        
        .error-list li:before {
            content: "<i class='fas fa-times'></i> ";
            color: #721c24;
            font-weight: bold;
            margin-right: 8px;
        }
        
        .success-message {
            background: #d4edda;
            color: #155724;
            padding: 15px;
            border-radius: 5px;
            margin-bottom: 20px;
            border-left: 4px solid #c3e6cb;
        }
        
        .section {
            background: white;
            border: 1px solid #ddd;
            padding: 25px;
            border-radius: 8px;
            margin-bottom: 20px;
        }
        
        .section-title {
            font-size: 14px;
            font-weight: 700;
            color: #333;
            text-transform: uppercase;
            margin-bottom: 20px;
            padding-bottom: 12px;
            border-bottom: 2px solid #f0f0f0;
        }
        
        .form-grid {
            display: grid;
            grid-template-columns: 1fr 1fr 1fr 1fr;
            gap: 20px;
            margin-bottom: 20px;
        }
        
        .form-grid.full {
            grid-template-columns: 1fr;
        }
        
        .form-grid.half {
            grid-template-columns: 1fr 1fr;
        }
        
        .form-group {
            display: flex;
            flex-direction: column;
        }
        
        .form-group label {
            font-weight: 600;
            margin-bottom: 8px;
            font-size: 13px;
            color: #333;
        }
        
        .form-group input[type="text"],
        .form-group input[type="date"],
        .form-group input[type="time"],
        .form-group select,
        .form-group textarea {
            padding: 12px;
            border: 1px solid #ddd;
            border-radius: 5px;
            font-size: 13px;
            font-family: inherit;
        }
        
        .form-group textarea {
            resize: vertical;
            min-height: 100px;
        }
        
        .form-group input:focus,
        .form-group select:focus,
        .form-group textarea:focus {
            outline: none;
            border-color: #2E6F40;
            box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
        }
        
        .checkbox-group {
            display: flex;
            gap: 30px;
            margin: 15px 0;
        }
        
        .checkbox-item {
            display: flex;
            align-items: center;
            gap: 8px;
        }
        
        .checkbox-item input[type="checkbox"] {
            width: 18px;
            height: 18px;
            cursor: pointer;
        }
        
        .checkbox-item label {
            margin: 0;
            cursor: pointer;
            font-weight: 500;
            font-size: 13px;
        }
        
        .footer-info {
            background: #f9f9f9;
            padding: 15px;
            border-radius: 5px;
            font-size: 12px;
            color: #666;
            margin-bottom: 20px;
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
    </style>
</head>
<body>
    <!-- Sidebar Navigation -->
    
    <nav class="navbar" <?php echo $isIframe ? 'style="display:none;"' : ''; ?>>
        <div class="navbar-brand"><i class="fas fa-hospital-alt"></i> Campus Clinic Admin</div>
        <div class="navbar-right">
            <a href="../../auth/logout.php">Logout</a>
        </div>
    </nav>
    
    <div class="container" <?php echo $isIframe ? 'style="padding: 0; margin: 0; max-width: 100%;"' : ''; ?>>
        
        <h1 class="page-title" <?php echo $isIframe ? 'style="display:none;"' : ''; ?>>Health Incident & Accident Report</h1>
        
        <?php if ($message): ?>
            <div class="success-message">
                <?php echo htmlspecialchars($message['text']); ?>
            </div>
        <?php endif; ?>
        
        <?php if (!empty($errors)): ?>
            <div class="error-message">
                <strong>Please correct the following errors:</strong>
                <ul class="error-list">
                    <?php foreach ($errors as $error): ?>
                        <li><?php echo htmlspecialchars($error); ?></li>
                    <?php endforeach; ?>
                </ul>
            </div>
        <?php endif; ?>
        
        <form method="POST">
            <input type="hidden" name="action" value="submit">
            
            <!-- SECTION 1: INCIDENT OVERVIEW -->
            <div class="section">
                <div class="section-title">SECTION 1: INCIDENT OVERVIEW</div>
                <div class="form-grid">
                    <div class="form-group">
                        <label>Date of Incident</label>
                        <input type="date" name="date_of_incident" value="<?php echo date('Y-m-d'); ?>" required>
                    </div>
                    <div class="form-group">
                        <label>Time of Incident</label>
                        <input type="time" name="time_of_incident" value="<?php echo date('H:i'); ?>" required>
                    </div>
                    <div class="form-group">
                        <label>Location of Incident</label>
                        <input type="text" name="location_of_incident" placeholder="[ Gymnasium / Court ]" required>
                    </div>
                    <div class="form-group">
                        <label>Reported By (Witness)</label>
                        <input type="text" name="reported_by_witness" placeholder="[ Coach R. Santos ]">
                    </div>
                </div>
            </div>
            
            <!-- SECTION 2: INVOLVED STUDENT(S) -->
            <div class="section">
                <div class="section-title">SECTION 2: INVOLVED STUDENT(S)</div>
                <div class="form-grid half">
                    <div class="form-group">
                        <label>Student Name</label>
                        <input type="text" name="student_name" placeholder="[ Mateo A. Garcia ]" required>
                    </div>
                    <div class="form-group">
                        <label>Student ID (Optional)</label>
                        <input type="text" name="student_id" placeholder="[ STU-2024-001 ]">
                    </div>
                </div>
                
                <div class="form-group" style="margin-top: 15px;">
                    <label>Nature of Injury</label>
                    <select name="nature_of_injury" required>
                        <option value="">-- Select Nature of Injury --</option>
                        <option value="Sprain">Sprain</option>
                        <option value="Fracture">Fracture</option>
                        <option value="Laceration">Laceration / Cut</option>
                        <option value="Contusion">Contusion / Bruising</option>
                        <option value="Abrasion">Abrasion</option>
                        <option value="Dislocation">Dislocation</option>
                        <option value="Concussion">Concussion</option>
                        <option value="Burn">Burn</option>
                        <option value="Poisoning">Poisoning / Ingestion</option>
                        <option value="Allergic Reaction">Allergic Reaction</option>
                        <option value="Other">Other</option>
                    </select>
                </div>
                
                <div class="form-group" style="margin-top: 15px;">
                    <label>Incident Description (Narrative)</label>
                    <textarea name="narrative" placeholder="Student landed awkwardly on right ankle after a jump shot during PE class. Swelling was immediate." required></textarea>
                </div>
            </div>
            
            <!-- SECTION 3: EMERGENCY RESPONSE -->
            <div class="section">
                <div class="section-title">SECTION 3: EMERGENCY RESPONSE</div>
                
                <label style="font-weight: 600; margin-bottom: 12px; display: block;">Action Taken:</label>
                <div class="checkbox-group">
                    <div class="checkbox-item">
                        <input type="checkbox" name="action_first_aid" id="action_first_aid">
                        <label for="action_first_aid">First Aid Applied (Ice/Bandage)</label>
                    </div>
                    <div class="checkbox-item">
                        <input type="checkbox" name="action_hospital" id="action_hospital">
                        <label for="action_hospital">Sent to Hospital / ER</label>
                    </div>
                    <div class="checkbox-item">
                        <input type="checkbox" name="action_parents" id="action_parents">
                        <label for="action_parents">Parents/Guardian Notified</label>
                    </div>
                </div>
                
                <div class="form-group" style="margin-top: 25px;">
                    <label>Outcome / Disposition</label>
                    <textarea name="outcome" placeholder="Student fetched by parents. Recommended X-Ray." required></textarea>
                </div>
            </div>
            
            <!-- Footer Info -->
            <div class="footer-info">
                Reported By: <strong><?php echo htmlspecialchars($_SESSION['full_name'] ?? 'Staff'); ?></strong> | 
                Date Filed: <strong><?php echo date('M d, Y'); ?></strong>
            </div>
            
            <!-- Action Buttons -->
            <div class="button-group">
                <a href="index.php" class="btn btn-secondary">[CANCEL]</a>
                <button type="submit" class="btn btn-primary">[SUBMIT INCIDENT REPORT]</button>
            </div>
        </form>
    </div>
</body>
</html>

