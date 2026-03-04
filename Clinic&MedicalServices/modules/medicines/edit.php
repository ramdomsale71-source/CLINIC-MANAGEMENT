<?php
/**
 * Medicine Edit Page
 */

session_start();
require_once '../../config/database.php';
require_once '../../config/constants.php';
require_once '../../includes/functions.php';

// Allow both nurses and supply officers to adjust stock
checkRoleAccess([ROLE_NURSE, ROLE_SUPPLY_OFFICER]);

$id = isset($_GET['id']) ? (int)$_GET['id'] : 0;

try {
    $stmt = $pdo->prepare('SELECT * FROM medicines WHERE id = ?');
    $stmt->execute([$id]);
    $medicine = $stmt->fetch();
    
    if (!$medicine) {
        die('Medicine not found');
    }
} catch (PDOException $e) {
    die('Database error');
}

$error = '';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $quantity = isset($_POST['quantity']) ? (int)$_POST['quantity'] : 0;
    $expirationDate = sanitize($_POST['expiration_date'] ?? '');
    $status = sanitize($_POST['status'] ?? 'Active');
    $lowStockThreshold = isset($_POST['low_stock_threshold']) ? (int)$_POST['low_stock_threshold'] : 10;
    
    try {
        $stmt = $pdo->prepare('
            UPDATE medicines 
            SET quantity = ?, expiration_date = ?, status = ?, low_stock_threshold = ?, updated_at = NOW()
            WHERE id = ?
        ');
        $result = $stmt->execute([$quantity, $expirationDate ?: null, $status, $lowStockThreshold, $id]);
        
        if ($result) {
            logActivity($_SESSION['user_id'], 'UPDATE_MEDICINE', 'Updated medicine: ' . $medicine['medicine_name'], $pdo);
            redirectWithMessage('view.php?id=' . $id, 'Medicine updated successfully', 'success');
        }
    } catch (PDOException $e) {
        $error = 'Database error: ' . $e->getMessage();
    }
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Medicine - Clinic System</title>
    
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
        .container { max-width: 700px; margin: 0 auto; padding: 30px 20px; }
        .form-container { background: white; padding: 30px; border-radius: 8px; border: 1px solid #e0e0e0; }
        .form-title { font-size: 24px; font-weight: 700; margin-bottom: 30px; }
        .form-group { display: flex; flex-direction: column; margin-bottom: 20px; }
        .form-group label { margin-bottom: 8px; font-weight: 600; }
        .form-group input, .form-group select { padding: 12px; border: 1px solid #ddd; border-radius: 5px; font-size: 14px; }
        .message-alert { background: #f8d7da; color: #721c24; padding: 15px; border-radius: 5px; margin-bottom: 20px; }
        .form-actions { display: flex; gap: 15px; justify-content: flex-end; margin-top: 30px; }
        .btn { padding: 12px 30px; border: none; border-radius: 5px; cursor: pointer; font-weight: 600; text-decoration: none; }
        .btn-submit { background: #2E6F40; color: white; }
        .btn-cancel { background: #eee; color: #333; }
    </style>
</head>
<body>
    <nav class="navbar">
        <div class="navbar-brand"><i class="fas fa-prescription-bottle-alt"></i> Edit Medicine</div>
        <div class="navbar-right">
            <a href="../../auth/logout.php" class="logout-btn">Logout</a>
        </div>
    </nav>
    
    <div style="padding: 15px 30px; border-bottom: 1px solid #e0e0e0; background: #f9fafb;">
        <a href="../../dashboard.php" style="color: #2E6F40; text-decoration: none; font-weight: 600;">← Back to Main Dashboard</a>
    </div>
    
    <div class="container">
        <div class="form-container">
            <div class="form-title"><i class="fas fa-pencil-alt"></i> Edit Medicine</div>
            
            <?php if ($error): ?>
                <div class="message-alert"><?php echo htmlspecialchars($error); ?></div>
            <?php endif; ?>
            
            <form method="POST">
                <div class="form-group">
                    <label for="medicine_name">Medicine Name</label>
                    <input type="text" id="medicine_name" value="<?php echo htmlspecialchars($medicine['medicine_name']); ?>" disabled>
                </div>
                
                <div class="form-group">
                    <label for="quantity">Quantity *</label>
                    <input type="number" id="quantity" name="quantity" value="<?php echo $medicine['quantity']; ?>" required min="0">
                </div>
                
                <div class="form-group">
                    <label for="expiration_date">Expiration Date</label>
                    <input type="date" id="expiration_date" name="expiration_date" value="<?php echo $medicine['expiration_date'] ?? ''; ?>">
                </div>
                
                <div class="form-group">
                    <label for="low_stock_threshold">Low Stock Threshold</label>
                    <input type="number" id="low_stock_threshold" name="low_stock_threshold" value="<?php echo $medicine['low_stock_threshold']; ?>" min="1">
                </div>
                
                <div class="form-group">
                    <label for="status">Status</label>
                    <select id="status" name="status">
                        <option value="Active" <?php echo $medicine['status'] === 'Active' ? 'selected' : ''; ?>>Active</option>
                        <option value="Inactive" <?php echo $medicine['status'] === 'Inactive' ? 'selected' : ''; ?>>Inactive</option>
                        <option value="Expired" <?php echo $medicine['status'] === 'Expired' ? 'selected' : ''; ?>>Expired</option>
                    </select>
                </div>
                
                <div class="form-actions">
                    <a href="view.php?id=<?php echo $medicine['id']; ?>" class="btn btn-cancel">Cancel</a>
                    <button type="submit" class="btn btn-submit"><i class="fas fa-save"></i> Save Changes</button>
                </div>
            </form>
        </div>
    </div>
</body>
</html>

