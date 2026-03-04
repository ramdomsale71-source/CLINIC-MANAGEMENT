<?php
/**
 * View Single Incident Report
 */

session_start();
require_once '../../config/database.php';
require_once '../../config/constants.php';
require_once '../../includes/functions.php';

checkRoleAccess([ROLE_NURSE, ROLE_DOCTOR]);

$message = getFlashMessage();

$incidentId = isset($_GET['id']) ? (int)$_GET['id'] : 0;
$incident = null;

if ($incidentId) {
    try {
        $stmt = $pdo->prepare('
            SELECT ir.*, u.full_name as reporter_name
            FROM incident_reports ir
            LEFT JOIN users u ON ir.filed_by = u.id
            WHERE ir.id = ?
            LIMIT 1
        ');
        $stmt->execute([$incidentId]);
        $incident = $stmt->fetch();
        
        if (!$incident) {
            die('Incident report not found');
        }
    } catch (PDOException $e) {
        die('Database error: ' . $e->getMessage());
    }
}

if (!$incident) {
    die('Invalid incident ID');
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>View Incident Report - Clinic System</title>
    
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
        
        .print-button-toolbar {
            position: sticky;
            top: 0;
            background: white;
            padding: 20px 30px;
            margin-bottom: 20px;
            border-bottom: 1px solid #e8e8e8;
            display: flex;
            justify-content: flex-end;
            gap: 10px;
            z-index: 50;
        }
        
        .btn-print-sticky {
            background: linear-gradient(135deg, #2E6F40 0%, #253D2C 100%);
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 0px;
            font-size: 13px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
        }
        
        .btn-print-sticky:hover {
            background: #253D2C;
            transform: translateY(-1px);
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
        
        .info-grid {
            display: grid;
            grid-template-columns: 1fr 1fr 1fr 1fr;
            gap: 20px;
            margin-bottom: 20px;
        }
        
        .info-item {
            display: flex;
            flex-direction: column;
        }
        
        .info-label {
            font-weight: 600;
            font-size: 12px;
            color: #666;
            text-transform: uppercase;
            margin-bottom: 8px;
        }
        
        .info-value {
            font-size: 14px;
            color: #333;
            font-weight: 500;
        }
        
        .narrative-box {
            padding: 15px 0;
            margin-top: 15px;
            line-height: 1.6;
            color: #555;
        }
        
        .checkbox-status {
            display: inline-block;
            margin-right: 15px;
            margin-bottom: 10px;
        }
        
        .checkbox-status input {
            margin-right: 5px;
            cursor: default;
            pointer-events: none;
        }
        
        .footer-info {
            padding: 15px 0;
            border-top: 1px solid #e0e0e0;
            margin-top: 30px;
            font-size: 12px;
            color: #666;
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

        .alert {
            padding: 15px 20px;
            border-radius: 5px;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            gap: 10px;
            font-weight: 500;
        }

        .alert-success {
            background: #d4edda;
            color: #155724;
            border: 1px solid #c3e6cb;
        }

        .alert-error {
            background: #f8d7da;
            color: #721c24;
            border: 1px solid #f5c6cb;
        }

        .alert-info {
            background: #d1ecf1;
            color: #0c5460;
            border: 1px solid #bee5eb;
        }
        
        @media print {
            body {
                background: white;
            }
            
            .navbar {
                position: static;
            }
            
            .print-button-toolbar {
                display: none !important;
            }
            
            .button-group {
                display: none !important;
            }
            
            .back-link {
                display: none !important;
            }
            
            .alert {
                display: none !important;
            }
        }
    </style>
</head>
<body>
    <!-- Sidebar Navigation -->
    
    <nav class="navbar">
        <div class="navbar-brand"><i class="fas fa-hospital-alt"></i> Campus Clinic Admin</div>
        <div class="navbar-right">
            <a href="../../auth/logout.php">Logout</a>
        </div>
    </nav>
    
    <div class="print-button-toolbar">
        <button class="btn-print-sticky" onclick="printIncidentReport()"><i class="fas fa-print"></i> Print Report</button>
    </div>
    
    <div class="container">
        <a href="index.php" class="back-link">< Back to Incident Reports</a>
        
        <h1 class="page-title"># Incident Report Details</h1>
        
        <?php if ($message): ?>
            <div class="alert alert-<?php echo $message['type']; ?>">
                <?php if ($message['type'] === 'success'): ?><i class="fas fa-check-circle"></i> <?php endif; ?>
                <?php if ($message['type'] === 'error'): ?><i class="fas fa-times-circle"></i> <?php endif; ?>
                <?php if ($message['type'] === 'info'): ?>ℹ️ <?php endif; ?>
                <?php echo htmlspecialchars($message['text']); ?>
            </div>
        <?php endif; ?>
        
        <!-- SECTION 1: INCIDENT OVERVIEW -->
        <div class="section">
            <div class="section-title">SECTION 1: INCIDENT OVERVIEW</div>
            <div class="info-grid">
                <div class="info-item">
                    <div class="info-label">Date of Incident</div>
                    <div class="info-value"><?php echo date('M d, Y', strtotime($incident['date_of_incident'])); ?></div>
                </div>
                <div class="info-item">
                    <div class="info-label">Time of Incident</div>
                    <div class="info-value"><?php echo date('h:i A', strtotime($incident['time_of_incident'])); ?></div>
                </div>
                <div class="info-item">
                    <div class="info-label">Location</div>
                    <div class="info-value"><?php echo htmlspecialchars($incident['location']); ?></div>
                </div>
                <div class="info-item">
                    <div class="info-label">Reported By (Witness)</div>
                    <div class="info-value"><?php echo htmlspecialchars($incident['reported_by_witness'] ?? '-'); ?></div>
                </div>
            </div>
        </div>
        
        <!-- SECTION 2: INVOLVED STUDENT(S) -->
        <div class="section">
            <div class="section-title">SECTION 2: INVOLVED STUDENT(S)</div>
            <div class="info-grid" style="grid-template-columns: 1fr 1fr;">
                <div class="info-item">
                    <div class="info-label">Student Name</div>
                    <div class="info-value"><?php echo htmlspecialchars($incident['student_name']); ?></div>
                </div>
                <div class="info-item">
                    <div class="info-label">Student ID</div>
                    <div class="info-value"><?php echo htmlspecialchars($incident['student_id'] ?? '-'); ?></div>
                </div>
            </div>
            <div class="info-item">
                <div class="info-label" style="margin-top: 15px;">Nature of Injury</div>
                <div class="info-value"><?php echo htmlspecialchars($incident['nature_of_injury']); ?></div>
            </div>
            <div class="narrative-box">
                <strong>Incident Description:</strong><br>
                <?php echo nl2br(htmlspecialchars($incident['narrative'])); ?>
            </div>
        </div>
        
        <!-- SECTION 3: EMERGENCY RESPONSE -->
        <div class="section">
            <div class="section-title">SECTION 3: EMERGENCY RESPONSE</div>
            
            <div style="margin-bottom: 20px;">
                <strong>Actions Taken:</strong>
                <div style="margin-top: 15px; display: flex; flex-wrap: wrap; gap: 20px;">
                    <div style="font-size: 13px; color: #333;">
                        <i class="fas fa-<?php echo $incident['first_aid_applied'] ? 'check-circle' : 'times-circle'; ?>" style="margin-right: 6px; color: <?php echo $incident['first_aid_applied'] ? '#28a745' : '#999'; ?>;"></i>
                        <span style="font-weight: 500;">First Aid Applied</span>
                    </div>
                    <div style="font-size: 13px; color: #333;">
                        <i class="fas fa-<?php echo $incident['sent_to_hospital'] ? 'check-circle' : 'times-circle'; ?>" style="margin-right: 6px; color: <?php echo $incident['sent_to_hospital'] ? '#28a745' : '#999'; ?>;"></i>
                        <span style="font-weight: 500;">Sent to Hospital</span>
                    </div>
                    <div style="font-size: 13px; color: #333;">
                        <i class="fas fa-<?php echo $incident['parents_notified'] ? 'check-circle' : 'times-circle'; ?>" style="margin-right: 6px; color: <?php echo $incident['parents_notified'] ? '#28a745' : '#999'; ?>;"></i>
                        <span style="font-weight: 500;">Parents Notified</span>
                    </div>
                </div>
            </div>
            
            <div class="info-item">
                <div class="info-label">Outcome / Disposition</div>
                <div class="narrative-box">
                    <?php echo nl2br(htmlspecialchars($incident['outcome'])); ?>
                </div>
            </div>
        </div>
        
        <!-- Footer Info -->
        <div class="footer-info">
            Reported By: <strong><?php echo htmlspecialchars($incident['reporter_name'] ?? 'Staff'); ?></strong> | 
            Date Filed: <strong><?php echo date('M d, Y', strtotime($incident['created_at'])); ?></strong> |
            Record ID: <strong>#<?php echo str_pad($incident['id'], 6, '0', STR_PAD_LEFT); ?></strong>
        </div>
        
        <!-- Action Buttons -->
        <div class="button-group">
            <a href="index.php" class="btn btn-secondary">[BACK TO LIST]</a>
        </div>
    </div>
    
    <script>
        function printIncidentReport() {
            // Prepare incident data directly from PHP data
            const incidentData = {
                incidentId: '<?php echo $incident['id']; ?>',
                dateOfIncident: '<?php echo date('M d, Y', strtotime($incident['date_of_incident'])); ?>',
                timeOfIncident: '<?php echo date('h:i A', strtotime($incident['time_of_incident'])); ?>',
                location: '<?php echo addslashes($incident['location']); ?>',
                reportedByWitness: '<?php echo addslashes($incident['reported_by_witness'] ?? '-'); ?>',
                studentName: '<?php echo addslashes($incident['student_name']); ?>',
                studentId: '<?php echo addslashes($incident['student_id'] ?? '-'); ?>',
                natureOfInjury: '<?php echo addslashes($incident['nature_of_injury']); ?>',
                narrative: '<?php echo addslashes($incident['narrative']); ?>',
                firstAidApplied: <?php echo $incident['first_aid_applied'] ? 'true' : 'false'; ?>,
                sentToHospital: <?php echo $incident['sent_to_hospital'] ? 'true' : 'false'; ?>,
                parentsNotified: <?php echo $incident['parents_notified'] ? 'true' : 'false'; ?>,
                outcome: '<?php echo addslashes($incident['outcome']); ?>'
            };
            
            // Store in localStorage and open template
            localStorage.setItem('incidentReportData', JSON.stringify(incidentData));
            window.open('incident_report_template.html', 'IncidentReport', 'width=1000,height=800');
        }
    </script>
</body>
</html>

