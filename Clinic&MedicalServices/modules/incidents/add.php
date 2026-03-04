<?php
/**
 * Module 5: Add Incident Report
 * Only Nurse can create incident reports
 */

session_start();
require_once '../../config/database.php';
require_once '../../config/constants.php';
require_once '../../includes/functions.php';

checkRoleAccess(ROLE_NURSE);

$error = '';

// Get students for dropdown
$studentStmt = $pdo->prepare('SELECT student_id, full_name FROM medical_records WHERE status = ? ORDER BY full_name');
$studentStmt->execute(['Active']);
$students = $studentStmt->fetchAll();

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $studentId = sanitize($_POST['student_id'] ?? '');
    $incidentDate = sanitize($_POST['incident_date'] ?? '');
    $incidentTime = sanitize($_POST['incident_time'] ?? '');
    $location = sanitize($_POST['location'] ?? '');
    $description = sanitize($_POST['description'] ?? '');
    $personsInvolved = sanitize($_POST['persons_involved'] ?? '');
    $actionTaken = sanitize($_POST['action_taken'] ?? '');
    $severity = sanitize($_POST['severity'] ?? '');
    
    if (empty($incidentDate) || empty($location) || empty($description) || empty($actionTaken)) {
        $error = 'Incident date, location, description, and action taken are required';
    } else {
        try {
            $incidentDateTime = $incidentDate . ' ' . ($incidentTime ?: '00:00:00');
            
            $stmt = $pdo->prepare("
                INSERT INTO incident_reports 
                (student_id, incident_date, location, description, persons_involved, action_taken, severity, reported_by, created_at)
                VALUES (?, ?, ?, ?, ?, ?, ?, ?, NOW())
            ");
            
            $result = $stmt->execute([
                $studentId ?: null, $incidentDateTime, $location, $description, $personsInvolved, $actionTaken, $severity, $_SESSION['user_id']
            ]);
            
            if ($result) {
                logActivity($_SESSION['user_id'], 'CREATE_INCIDENT', 'Created incident report - Severity: ' . $severity, $pdo);
                redirectWithMessage('index.php', 'Incident report created successfully', 'success');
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
    <title>Report Incident - Clinic System</title>
    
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
            background: linear-gradient(135deg, #2E6F40 0%, #253D2C 100%);
            padding: 15px 30px;
            color: white;
            display: flex;
            justify-content: space-between;
        }
        .navbar-right {
            display: flex;
            gap: 15px;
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
        .form-group.full-width {
            grid-column: 1 / -1;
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
        <div><i class="fas fa-hospital-alt"></i> Report Incident</div>
        <div class="navbar-right">
            <a href="../../auth/logout.php" class="logout-btn">Logout</a>
        </div>
    </nav>
    
    <div style="padding: 15px 30px; border-bottom: 1px solid #e0e0e0; background: #f9fafb;">
        <a href="../../dashboard.php" style="color: #2E6F40; text-decoration: none; font-weight: 600;">← Back to Main Dashboard</a>
    </div>
    
    <div class="container">
        <div class="form-container">
            <div class="form-title"><i class="fas fa-exclamation-triangle"></i> Report Health Incident</div>
            
            <?php if ($error): ?>
                <div class="message-alert"><?php echo htmlspecialchars($error); ?></div>
            <?php endif; ?>
            
            <form method="POST">
                <!-- Incident Details -->
                <div style="margin-bottom: 30px;">
                    <div style="font-size: 18px; font-weight: 600; margin-bottom: 20px; padding-bottom: 10px; border-bottom: 2px solid #2E6F40;">
                        Incident Details
                    </div>
                    <div class="form-grid">
                        <div class="form-group">
                            <label for="incident_date">Incident Date *</label>
                            <input type="date" id="incident_date" name="incident_date" required value="<?php echo date('Y-m-d'); ?>">
                        </div>
                        <div class="form-group">
                            <label for="incident_time">Incident Time</label>
                            <input type="time" id="incident_time" name="incident_time" value="<?php echo date('H:i'); ?>">
                        </div>
                        <div class="form-group">
                            <label for="location">Location *</label>
                            <input type="text" id="location" name="location" required placeholder="e.g., School Gymnasium">
                        </div>
                        <div class="form-group">
                            <label for="severity">Severity *</label>
                            <select id="severity" name="severity" required>
                                <option value="">Select severity...</option>
                                <option value="Minor">Minor</option>
                                <option value="Moderate">Moderate</option>
                                <option value="Severe">Severe</option>
                                <option value="Critical">Critical</option>
                            </select>
                        </div>
                        <div class="form-group">
                            <label for="student_id">Student Involved (Optional)</label>
                            <select id="student_id" name="student_id">
                                <option value="">-- Select Student --</option>
                                <?php foreach ($students as $student): ?>
                                    <option value="<?php echo htmlspecialchars($student['student_id']); ?>">
                                        <?php echo htmlspecialchars($student['student_id'] . ' - ' . $student['full_name']); ?>
                                    </option>
                                <?php endforeach; ?>
                            </select>
                        </div>
                    </div>
                </div>
                
                <!-- Description -->
                <div style="margin-bottom: 30px;">
                    <div style="font-size: 18px; font-weight: 600; margin-bottom: 20px; padding-bottom: 10px; border-bottom: 2px solid #2E6F40;">
                        Incident Description
                    </div>
                    <div class="form-grid">
                        <div class="form-group full-width">
                            <label for="description">Description of Incident *</label>
                            <textarea id="description" name="description" required placeholder="Describe what happened in detail..."></textarea>
                        </div>
                        <div class="form-group full-width">
                            <label for="persons_involved">Persons Involved</label>
                            <textarea id="persons_involved" name="persons_involved" placeholder="List all persons involved..."></textarea>
                        </div>
                        <div class="form-group full-width">
                            <label for="action_taken">Action Taken *</label>
                            <textarea id="action_taken" name="action_taken" required placeholder="What action was taken to address the incident..."></textarea>
                        </div>
                    </div>
                </div>
                
                <!-- Form Actions -->
                <div class="form-actions">
                    <a href="index.php" class="btn-cancel">Cancel</a>
                    <button type="submit" class="btn-submit"><i class="fas fa-pen"></i> Submit Report</button>
                </div>
            </form>
        </div>
    </div>
</body>
</html>

