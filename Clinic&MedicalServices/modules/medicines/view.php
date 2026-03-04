<?php
/**
 * Medicine View Page
 */

session_start();
require_once '../../config/database.php';
require_once '../../config/constants.php';
require_once '../../includes/functions.php';

checkRoleAccess([ROLE_NURSE, ROLE_SUPPLY_OFFICER]);

$id = isset($_GET['id']) ? (int)$_GET['id'] : 0;

try {
    $stmt = $pdo->prepare('SELECT * FROM medicines WHERE id = ?');
    $stmt->execute([$id]);
    $medicine = $stmt->fetch();
    
    if (!$medicine) {
        die('Medicine not found');
    }
    
    // Get dispensing history
    $histStmt = $pdo->prepare('
        SELECT mdl.*, m.full_name as student_name, u.full_name as dispensed_by_name
        FROM medicine_dispensing_log mdl
        LEFT JOIN medical_records m ON mdl.student_id = m.student_id
        LEFT JOIN users u ON mdl.dispensed_by = u.id
        WHERE mdl.medicine_id = ?
        ORDER BY mdl.dispensed_at DESC
        LIMIT 10
    ');
    $histStmt->execute([$id]);
    $dispensingHistory = $histStmt->fetchAll();
} catch (PDOException $e) {
    die('Database error');
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>View Medicine - Clinic System</title>
    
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
        .container { max-width: 1000px; margin: 0 auto; padding: 30px 20px; }
        .page-header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 30px; }
        .page-title { font-size: 28px; font-weight: 700; }
        .btn { padding: 10px 20px; border: none; border-radius: 5px; cursor: pointer; text-decoration: none; font-weight: 600; }
        .btn-back { background: #eee; color: #333; }
        .btn-edit { background: #ffc107; color: #333; }
        .info-card { background: white; padding: 25px; border-radius: 8px; border: 1px solid #e0e0e0; margin-bottom: 20px; }
        .card-title { font-size: 18px; font-weight: 600; margin-bottom: 20px; padding-bottom: 10px; border-bottom: 2px solid #2E6F40; }
        .info-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(250px, 1fr)); gap: 20px; }
        .info-item { padding-bottom: 15px; }
        .info-label { font-weight: 600; color: #666; font-size: 12px; text-transform: uppercase; margin-bottom: 5px; }
        .info-value { font-size: 16px; color: #333; }
        .status-badge { display: inline-block; padding: 5px 10px; border-radius: 20px; font-size: 12px; font-weight: 600; }
        .status-active { background: #d4edda; color: #155724; }
        .status-inactive { background: #e2e3e5; color: #383d41; }
        .qty-low { color: #dc3545; font-weight: 600; }
        .qty-ok { color: #28a745; }
        table { width: 100%; border-collapse: collapse; }
        th { background: #f8f9fa; padding: 12px; text-align: left; font-weight: 600; font-size: 13px; border-bottom: 2px solid #eee; }
        td { padding: 12px; border-bottom: 1px solid #eee; font-size: 13px; }
        tr:hover { background: #f9f9f9; }
    </style>
</head>
<body>
    <nav class="navbar">
        <div class="navbar-brand"><i class="fas fa-prescription-bottle-alt"></i> Medicine Details</div>
        <div class="navbar-right">
            <a href="../../auth/logout.php" class="logout-btn">Logout</a>
        </div>
    </nav>
    
    <div style="padding: 15px 30px; border-bottom: 1px solid #e0e0e0; background: #f9fafb;">
        <a href="../../dashboard.php" style="color: #2E6F40; text-decoration: none; font-weight: 600;">← Back to Main Dashboard</a>
    </div>
    
    <div class="container">
        <div class="page-header">
            <h1 class="page-title"><?php echo htmlspecialchars($medicine['medicine_name']); ?></h1>
            <?php if (hasRole(ROLE_SUPPLY_OFFICER)): ?>
                <a href="edit.php?id=<?php echo $medicine['id']; ?>" class="btn btn-edit"><i class="fas fa-pencil-alt"></i> Edit</a>
            <?php endif; ?>
        </div>
        
        <!-- Medicine Information -->
        <div class="info-card">
            <div class="card-title">Medicine Information</div>
            <div class="info-grid">
                <div class="info-item">
                    <div class="info-label">Medicine Name</div>
                    <div class="info-value"><?php echo htmlspecialchars($medicine['medicine_name']); ?></div>
                </div>
                <div class="info-item">
                    <div class="info-label">Generic Name</div>
                    <div class="info-value"><?php echo htmlspecialchars($medicine['generic_name'] ?? 'N/A'); ?></div>
                </div>
                <div class="info-item">
                    <div class="info-label">Current Stock</div>
                    <div class="info-value <?php echo $medicine['quantity'] <= $medicine['low_stock_threshold'] ? 'qty-low' : 'qty-ok'; ?>">
                        <?php echo $medicine['quantity']; ?> <?php echo htmlspecialchars($medicine['unit'] ?? ''); ?>
                    </div>
                </div>
                <div class="info-item">
                    <div class="info-label">Expiration Date</div>
                    <div class="info-value"><?php echo $medicine['expiration_date'] ? formatDate($medicine['expiration_date']) : '-'; ?></div>
                </div>
                <div class="info-item">
                    <div class="info-label">Low Stock Threshold</div>
                    <div class="info-value"><?php echo $medicine['low_stock_threshold']; ?> units</div>
                </div>
                <div class="info-item">
                    <div class="info-label">Status</div>
                    <div class="info-value">
                        <span class="status-badge status-<?php echo strtolower($medicine['status']); ?>">
                            <?php echo htmlspecialchars($medicine['status']); ?>
                        </span>
                    </div>
                </div>
                <div class="info-item">
                    <div class="info-label">Supplier</div>
                    <div class="info-value"><?php echo htmlspecialchars($medicine['supplier'] ?? '-'); ?></div>
                </div>
                <div class="info-item">
                    <div class="info-label">Cost Per Unit</div>
                    <div class="info-value">₱<?php echo number_format($medicine['cost_per_unit'] ?? 0, 2); ?></div>
                </div>
            </div>
        </div>
        
        <!-- Dispensing History -->
        <div class="info-card">
            <div class="card-title">Recent Dispensing History</div>
            <?php if (count($dispensingHistory) > 0): ?>
                <table>
                    <thead>
                        <tr>
                            <th>Dispensed Date</th>
                            <th>Student</th>
                            <th>Quantity</th>
                            <th>Reason</th>
                            <th>Dispensed By</th>
                        </tr>
                    </thead>
                    <tbody>
                        <?php foreach ($dispensingHistory as $disp): ?>
                            <tr>
                                <td><?php echo formatDateTime($disp['dispensed_at']); ?></td>
                                <td><?php echo htmlspecialchars($disp['student_name'] ?? 'N/A'); ?></td>
                                <td><?php echo $disp['quantity_dispensed']; ?></td>
                                <td><?php echo htmlspecialchars($disp['reason'] ?? '-'); ?></td>
                                <td><?php echo htmlspecialchars($disp['dispensed_by_name']); ?></td>
                            </tr>
                        <?php endforeach; ?>
                    </tbody>
                </table>
            <?php else: ?>
                <p style="color: #999; text-align: center; padding: 20px;">No dispensing records</p>
            <?php endif; ?>
        </div>
    </div>
</body>
</html>

