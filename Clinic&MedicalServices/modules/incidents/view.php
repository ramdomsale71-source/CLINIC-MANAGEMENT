<?php
/**
 * Module 5: View Incident Report
 */

session_start();
require_once '../../config/database.php';
require_once '../../config/constants.php';
require_once '../../includes/functions.php';

checkRoleAccess([ROLE_NURSE, ROLE_ADMIN, ROLE_DOCTOR]);

$id = isset($_GET['id']) ? (int)$_GET['id'] : 0;

try {
    $stmt = $pdo->prepare('
        SELECT ir.*, m.full_name as student_name, u.full_name as reported_by_name
        FROM incident_reports ir
        LEFT JOIN medical_records m ON ir.student_id = m.student_id
        LEFT JOIN users u ON ir.reported_by = u.id
        WHERE ir.id = ?
    ');
    $stmt->execute([$id]);
    $incident = $stmt->fetch();
    
    if (!$incident) {
        die('Incident not found');
    }
} catch (PDOException $e) {
    die('Database error');
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>View Incident - Clinic System</title>
    
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    
    <!-- Modern CSS -->
    <link rel="stylesheet" href="../../assets/css/modern-template.css">
    <link rel="stylesheet" href="../../assets/css/style-modern.css">
    
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background: #f5f6fa; }
        .navbar { background: linear-gradient(135deg, #2E6F40 0%, #253D2C 100%); padding: 15px 30px; color: white; display: flex; justify-content: space-between; align-items: center; position: sticky; top: 0; z-index: 101; min-height: 70px; }
        .logout-btn { background: rgba(255, 255, 255, 0.2); color: white; border: none; padding: 8px 16px; border-radius: 5px; cursor: pointer; text-decoration: none; }
        .container { max-width: 900px; margin: 0 auto; padding: 30px 20px; }
        .page-header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 30px; }
        .page-title { font-size: 28px; font-weight: 700; }
        .info-card { background: white; padding: 25px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0, 0, 0, 0.08); margin-bottom: 20px; }
        .card-title { font-size: 18px; font-weight: 600; margin-bottom: 20px; padding-bottom: 10px; border-bottom: 2px solid #2E6F40; }
        .info-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(250px, 1fr)); gap: 20px; }
        .info-item { padding-bottom: 15px; }
        .info-label { font-weight: 600; color: #666; font-size: 12px; text-transform: uppercase; margin-bottom: 5px; }
        .info-value { font-size: 16px; color: #333; word-break: break-word; }
        .severity-badge { display: inline-block; padding: 5px 10px; border-radius: 20px; font-size: 12px; font-weight: 600; }
        .severity-minor { background: #d1ecf1; color: #0c5460; }
        .severity-moderate { background: #fff3cd; color: #856404; }
        .severity-severe { background: #f8d7da; color: #721c24; }
        .severity-critical { background: #c82333; color: white; }
        .btn-back, .btn-print { padding: 10px 20px; border: none; border-radius: 5px; cursor: pointer; font-weight: 600; text-decoration: none; }
        .btn-back { background: #eee; color: #333; }
        .btn-print { background: #2E6F40; color: white; }
        @media print { .page-header, .btn { display: none; } }
    </style>
</head>
<body>
    <nav class="navbar">
        <div class="navbar-brand"><i class="fas fa-hospital-alt"></i> Incident Report Details</div>
        <div class="navbar-right">
            <a href="../../auth/logout.php" class="logout-btn">Logout</a>
        </div>
    </nav>
    
    <div style="padding: 15px 30px; border-bottom: 1px solid #e0e0e0; background: #f9fafb;">
        <a href="../../dashboard.php" style="color: #2E6F40; text-decoration: none; font-weight: 600;">← Back to Main Dashboard</a>
    </div>
    
    <div class="container">
        <div class="page-header">
            <h1 class="page-title"><i class="fas fa-exclamation-triangle"></i> Incident Report</h1>
            <button onclick="performPrint()" class="btn-print" style="padding: 10px 20px; border: none; border-radius: 5px; background: #2E6F40; color: white; cursor: pointer; font-weight: 600;"><i class="fas fa-print"></i> Print</button>
        </div>
        
        <!-- Basic Information -->
        <div class="info-card">
            <div class="card-title">Incident Details</div>
            <div class="info-grid">
                <div class="info-item">
                    <div class="info-label">Date & Time</div>
                    <div class="info-value"><?php echo formatDateTime($incident['incident_date']); ?></div>
                </div>
                <div class="info-item">
                    <div class="info-label">Location</div>
                    <div class="info-value"><?php echo htmlspecialchars($incident['location']); ?></div>
                </div>
                <div class="info-item">
                    <div class="info-label">Severity</div>
                    <div class="info-value">
                        <span class="severity-badge severity-<?php echo strtolower($incident['severity']); ?>">
                            <?php echo htmlspecialchars($incident['severity']); ?>
                        </span>
                    </div>
                </div>
                <div class="info-item">
                    <div class="info-label">Student Involved</div>
                    <div class="info-value"><?php echo $incident['student_name'] ? htmlspecialchars($incident['student_name']) : '-'; ?></div>
                </div>
            </div>
        </div>
        
        <!-- Description -->
        <div class="info-card">
            <div class="card-title">Description</div>
            <div class="info-item">
                <div class="info-value" style="padding: 15px; background: #f9f9f9; border-radius: 5px; white-space: pre-wrap;">
                    <?php echo htmlspecialchars($incident['description']); ?>
                </div>
            </div>
        </div>
        
        <!-- Persons Involved -->
        <?php if ($incident['persons_involved']): ?>
            <div class="info-card">
                <div class="card-title">Persons Involved</div>
                <div class="info-item">
                    <div class="info-value" style="padding: 15px; background: #f9f9f9; border-radius: 5px; white-space: pre-wrap;">
                        <?php echo htmlspecialchars($incident['persons_involved']); ?>
                    </div>
                </div>
            </div>
        <?php endif; ?>
        
        <!-- Action Taken -->
        <div class="info-card">
            <div class="card-title">Action Taken</div>
            <div class="info-item">
                <div class="info-value" style="padding: 15px; background: #f9f9f9; border-radius: 5px; white-space: pre-wrap;">
                    <?php echo htmlspecialchars($incident['action_taken']); ?>
                </div>
            </div>
        </div>
        
        <!-- Report Information -->
        <div class="info-card">
            <div class="card-title">Report Information</div>
            <div class="info-grid">
                <div class="info-item">
                    <div class="info-label">Reported By</div>
                    <div class="info-value"><?php echo htmlspecialchars($incident['reported_by_name']); ?></div>
                </div>
                <div class="info-item">
                    <div class="info-label">Report Date</div>
                    <div class="info-value"><?php echo formatDateTime($incident['created_at']); ?></div>
                </div>
            </div>
        </div>
    </div>
    <script>
        function performPrint() {
            setTimeout(() => {
                window.print();
            }, 100);
        }
    </script>
</body>
</html>

