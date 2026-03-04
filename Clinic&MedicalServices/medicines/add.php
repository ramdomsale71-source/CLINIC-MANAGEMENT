<?php
/**
 * Module 3: Add New Medicine
 * Supply Officer and authorized staff can add medicines
 */

session_start();
require_once '../../config/database.php';
require_once '../../config/constants.php';
require_once '../../includes/functions.php';

// Allow any logged-in user to add medicines (can restrict by role if needed)
if (!isset($_SESSION['user_id'])) {
    header('Location: ../../auth/login.php');
    exit;
}

$error = '';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $medicineName = sanitize($_POST['medicine_name'] ?? '');
    $genericName = sanitize($_POST['generic_name'] ?? '');
    $dosage = sanitize($_POST['dosage'] ?? '');
    $quantity = isset($_POST['quantity']) ? (int)$_POST['quantity'] : 0;
    $unit = sanitize($_POST['unit'] ?? '');
    $expirationDate = sanitize($_POST['expiration_date'] ?? '');
    $lowStockThreshold = isset($_POST['low_stock_threshold']) ? (int)$_POST['low_stock_threshold'] : 10;
    $supplier = sanitize($_POST['supplier'] ?? '');
    $costPerUnit = isset($_POST['cost_per_unit']) ? (float)$_POST['cost_per_unit'] : 0;
    
    // Combine generic name and dosage for storage
    $fullGenericName = $genericName ? ($dosage ? "$genericName $dosage" : $genericName) : $dosage;
    
    if (empty($medicineName) || $quantity < 0) {
        $error = 'Medicine name and quantity are required';
    } else {
        try {
            $stmt = $pdo->prepare("
                INSERT INTO medicines 
                (medicine_name, generic_name, quantity, unit, expiration_date, low_stock_threshold, 
                 supplier, cost_per_unit, status, created_by, created_at)
                VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, NOW())
            ");
            
            $result = $stmt->execute([
                $medicineName, $fullGenericName, $quantity, $unit, $expirationDate ?: null,
                $lowStockThreshold, $supplier, $costPerUnit, 'Active', $_SESSION['user_id']
            ]);
            
            if ($result) {
                logActivity($_SESSION['user_id'], 'ADD_MEDICINE', 'Added medicine: ' . $medicineName, $pdo);
                redirectWithMessage('index.php', 'Medicine added successfully', 'success');
            }
        } catch (PDOException $e) {
            $error = 'Database error: ' . $e->getMessage();
        }
    }
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add Medicine - Clinic System</title>
    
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
        .container {
            max-width: 800px;
            margin: 0 auto;
            padding: 30px 20px;
        }
        .form-container {
            background: white;
            padding: 30px;
            border-radius: 8px;
            border: 1px solid #e0e0e0;
        }
        .form-title {
            font-size: 24px;
            font-weight: 700;
            margin-bottom: 30px;
        }
        .form-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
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
        }
        .form-group.full-width {
            grid-column: 1 / -1;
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
            background: #2E6F40;
            color: white;
        }
        .btn-cancel {
            background: #eee;
            color: #333;
        }
        .logout-btn {
            background: rgba(255, 255, 255, 0.2);
            color: white;
            padding: 8px 16px;
            border-radius: 5px;
            cursor: pointer;
            text-decoration: none;
            font-weight: 600;
        }
    </style>
</head>
<body>
    <nav class="navbar">
        <div><i class="fas fa-hospital-alt"></i> Add Medicine</div>
        <div style="display: flex; gap: 15px;">
            <a href="../../auth/logout.php" class="logout-btn">Logout</a>
        </div>
    </nav>
    
    <div style="padding: 15px 30px; border-bottom: 1px solid #e0e0e0; background: #f9fafb;">
        <a href="../../dashboard.php" style="color: #2E6F40; text-decoration: none; font-weight: 600;">← Back to Main Dashboard</a>
    </div>
    
    <div class="container">
        <div class="form-container">
            <div class="form-title"><i class="fas fa-plus"></i> Add New Medicine</div>
            
            <?php if ($error): ?>
                <div class="message-alert"><?php echo htmlspecialchars($error); ?></div>
            <?php endif; ?>
            
            <form method="POST">
                <div class="form-grid">
                    <div class="form-group">
                        <label for="medicine_name">Medicine Name *</label>
                        <input type="text" id="medicine_name" name="medicine_name" required 
                               placeholder="e.g., Amoxicillin">
                    </div>
                    <div class="form-group">
                        <label for="generic_name">Generic Name</label>
                        <input type="text" id="generic_name" name="generic_name" 
                               placeholder="e.g., Paracetamol">
                    </div>
                    <div class="form-group">
                        <label for="dosage">Dosage *</label>
                        <input type="text" id="dosage" name="dosage" required 
                               placeholder="e.g., 500mg, 10mg/ml">
                    </div>
                    <div class="form-group">
                        <label for="quantity">Quantity *</label>
                        <input type="number" id="quantity" name="quantity" required min="0" 
                               placeholder="e.g., 100">
                    </div>
                    <div class="form-group">
                        <label for="unit">Unit</label>
                        <select id="unit" name="unit" required>
                            <option value="">-- Select Unit --</option>
                            <option value="Tablets">Tablets</option>
                            <option value="Capsules">Capsules</option>
                            <option value="Bottles">Bottles</option>
                            <option value="ml">ml (Milliliters)</option>
                            <option value="Syrup">Syrup</option>
                            <option value="Injection">Injection</option>
                            <option value="Powder">Powder</option>
                            <option value="Patches">Patches</option>
                            <option value="Drops">Drops</option>
                            <option value="Pieces">Pieces</option>
                        </select>
                    </div>
                    <div class="form-group">
                        <label for="expiration_date">Expiration Date</label>
                        <input type="date" id="expiration_date" name="expiration_date">
                    </div>
                    <div class="form-group">
                        <label for="low_stock_threshold">Low Stock Threshold</label>
                        <input type="number" id="low_stock_threshold" name="low_stock_threshold" value="10" min="1">
                    </div>
                    <div class="form-group">
                        <label for="supplier">Supplier</label>
                        <input type="text" id="supplier" name="supplier" placeholder="Supplier name">
                    </div>
                    <div class="form-group">
                        <label for="cost_per_unit">Cost Per Unit</label>
                        <input type="number" id="cost_per_unit" name="cost_per_unit" step="0.01" placeholder="0.00">
                    </div>
                </div>
                
                <div class="form-actions">
                    <a href="index.php" class="btn-cancel">Cancel</a>
                    <button type="submit" class="btn-submit"><i class="fas fa-check-circle"></i> Add Medicine</button>
                </div>
            </form>
        </div>
    </div>
</body>
</html>

