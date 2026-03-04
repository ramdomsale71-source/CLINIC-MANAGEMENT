<?php
/**
 * Module 3: Medicine Inventory & Dispensing
 * Supply Officer manages stock, Nurse dispenses medicines
 */

session_start();
require_once '../../config/database.php';
require_once '../../config/constants.php';
require_once '../../includes/functions.php';

checkRoleAccess([ROLE_NURSE, ROLE_SUPPLY_OFFICER]);

// Get user info
$userName = $_SESSION['full_name'] ?? $_SESSION['username'] ?? 'User';
$userRole = $_SESSION['role'] ?? 'Guest';

// Handle AJAX POST request for adding medicine
if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['medicine_name'])) {
    header('Content-Type: application/json');
    
    $medicineName = sanitize($_POST['medicine_name'] ?? '');
    $genericName = sanitize($_POST['generic_name'] ?? '');
    $dosage = sanitize($_POST['dosage'] ?? '');
    $quantity = isset($_POST['quantity']) ? (int)$_POST['quantity'] : 0;
    $unit = sanitize($_POST['unit'] ?? '');
    $expirationDate = sanitize($_POST['expiration_date'] ?? '');
    $lowStockThreshold = isset($_POST['low_stock_threshold']) ? (int)$_POST['low_stock_threshold'] : 10;
    $supplier = sanitize($_POST['supplier'] ?? '');
    $costPerUnit = isset($_POST['cost_per_unit']) ? (float)$_POST['cost_per_unit'] : 0;
    
    $fullGenericName = $genericName ? ($dosage ? "$genericName $dosage" : $genericName) : $dosage;
    
    if (empty($medicineName)) {
        echo json_encode(['success' => false, 'message' => 'Medicine name is required']);
        exit;
    }
    
    if ($quantity < 0) {
        echo json_encode(['success' => false, 'message' => 'Quantity cannot be negative']);
        exit;
    }
    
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
            echo json_encode(['success' => true, 'message' => 'Medicine added successfully']);
        } else {
            echo json_encode(['success' => false, 'message' => 'Failed to add medicine']);
        }
    } catch (PDOException $e) {
        echo json_encode(['success' => false, 'message' => 'Database error: ' . $e->getMessage()]);
    }
    exit;
}

$page = isset($_GET['page']) ? (int)$_GET['page'] : 1;
$search = isset($_GET['search']) ? sanitize($_GET['search']) : '';

// Build query - show ALL medicines (no pagination)
$query = 'SELECT * FROM medicines WHERE 1=1';
$params = [];

if (!empty($search)) {
    $query .= ' AND (medicine_name LIKE ? OR generic_name LIKE ?)';
    $params[] = "%{$search}%";
    $params[] = "%{$search}%";
}

// Get all records ordered by name
$query .= ' ORDER BY medicine_name ASC';

$stmt = $pdo->prepare($query);
$stmt->execute($params);
$medicines = $stmt->fetchAll();

// Get low stock medicines (all items, not limited)
$lowStockStmt = $pdo->prepare('SELECT * FROM medicines WHERE quantity <= low_stock_threshold AND status = ? ORDER BY quantity ASC');
$lowStockStmt->execute(['Active']);
$lowStock = $lowStockStmt->fetchAll();

// Get Restock records
$restockStmt = $pdo->prepare('
    SELECT r.*, m.medicine_name, m.generic_name 
    FROM restock r 
    JOIN medicines m ON r.medicine_id = m.id 
    ORDER BY r.request_date DESC
');
$restockStmt->execute();
$restockRecords = $restockStmt->fetchAll();

// Get Dispensing Logs with patient names
$dispensingStmt = $pdo->prepare('
    SELECT 
        d.id,
        d.medicine_id,
        d.student_id,
        d.quantity_dispensed,
        d.reason,
        d.dispensed_at,
        d.dispensed_by,
        m.medicine_name,
        m.unit,
        mr.full_name as patient_name,
        u.full_name as dispensed_by_name
    FROM medicine_dispensing_log d
    LEFT JOIN medicines m ON d.medicine_id = m.id
    LEFT JOIN medical_records mr ON d.student_id = mr.student_id
    LEFT JOIN users u ON d.dispensed_by = u.id
    ORDER BY d.dispensed_at DESC
    LIMIT 100
');

try {
    $dispensingStmt->execute();
    $dispensingLogs = $dispensingStmt->fetchAll();
} catch (Exception $e) {
    $dispensingLogs = [];
    error_log("Dispensing logs error: " . $e->getMessage());
}

$message = getFlashMessage();
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Medicine Inventory - Clinic System</title>
    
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
        
        .container {
            max-width: 1400px;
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
        
        .page-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
            padding-bottom: 15px;
            border-bottom: 2px solid #e0e0e0;
        }
        
        .page-title {
            font-size: 28px;
            font-weight: 700;
            color: #333;
        }
        
        .search-filter-group {
            display: flex;
            gap: 15px;
            align-items: center;
        }
        
        .search-box {
            border: 1px solid #ddd;
            padding: 10px 12px;
            font-size: 14px;
            width: 350px;
            border-radius: 5px;
            transition: all 0.2s ease;
        }
        
        .search-box:focus {
            outline: none;
            border-color: #2E6F40;
            border: 1px solid #e0e0e0;
        }
        
        .filter-dropdown {
            border: 1px solid #ddd;
            padding: 10px 12px;
            font-size: 14px;
            cursor: pointer;
            width: 220px;
            border-radius: 5px;
            transition: border-color 0.3s ease;
        }
        
        .filter-dropdown:focus {
            outline: none;
            border-color: #2E6F40;
        }
        
        .quick-stats {
            border: 1px solid #ddd;
            padding: 15px 20px;
            margin: 20px 0;
            font-weight: 600;
            background: white;
            border-radius: 8px;
            border: 1px solid #e0e0e0;
            border-left: 4px solid #2E6F40;
        }
        
        .tabs {
            display: flex;
            gap: 0;
            border-bottom: 2px solid #e0e0e0;
            margin: 20px 0;
            background: white;
            border-radius: 8px 8px 0 0;
        }
        
        .tab-btn {
            padding: 12px 20px;
            border: none;
            background: transparent;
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
            animation: fadeIn 0.3s ease;
        }
        
        .tab-content.active {
            display: block;
        }
        
        @keyframes fadeIn {
            from { opacity: 0; }
            to { opacity: 1; }
        }
        
        .inventory-section {
            background: white;
            border-radius: 8px;
            padding: 25px;
            margin-bottom: 20px;
            border: 1px solid #e0e0e0;
        }
        
        .table-wrapper {
            overflow: auto;
            max-height: 400px;
        }
        
        .table-wrapper table {
            width: 100%;
        }
        
        .table-wrapper::-webkit-scrollbar {
            height: 8px;
        }
        
        .table-wrapper::-webkit-scrollbar-track {
            background: #f1f1f1;
        }
        
        .table-wrapper::-webkit-scrollbar-thumb {
            background: #2E6F40;
            border-radius: 4px;
        }
        
        .table-wrapper::-webkit-scrollbar-thumb:hover {
            background: #253D2C;
        }
        
        table {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 15px;
        }
        
        th {
            background: #f8f9fa;
            padding: 12px 15px;
            text-align: left;
            font-weight: 600;
            border-bottom: 2px solid #e0e0e0;
            font-size: 13px;
            color: #666;
            position: sticky;
            top: 0;
            z-index: 10;
        }
        
        .table-wrapper::-webkit-scrollbar {
            width: 8px;
        }
        
        .table-wrapper::-webkit-scrollbar-track {
            background: #f1f1f1;
            border-radius: 10px;
        }
        
        .table-wrapper::-webkit-scrollbar-thumb {
            background: #2E6F40;
            border-radius: 10px;
        }
        
        .table-wrapper::-webkit-scrollbar-thumb:hover {
            background: #253D2C;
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
        
        td {
            padding: 12px 15px;
            border-bottom: 1px solid #eee;
            font-size: 13px;
        }
        
        tr:hover {
            background: #f9fafb;
        }
        
        tr[data-status="expired"] {
            background: #fff5f5 !important;
            border-left: 4px solid #dc3545;
        }
        
        tr[data-status="expired"] td {
            color: #dc3545;
        }
        
        .status-ok {
            color: #28a745;
            font-weight: 600;
        }
        
        .status-low {
            color: #dc3545;
            font-weight: 600;
        }
        
        .status-expired {
            color: #dc3545;
            font-weight: 600;
        }
        
        .action-link {
            color: #2E6F40;
            text-decoration: none;
            margin-right: 15px;
            cursor: pointer;
            font-weight: 600;
            transition: all 0.3s ease;
        }
        
        .action-link:hover {
            text-decoration: underline;
        }
        
        .button-group {
            display: flex;
            gap: 15px;
            margin-top: 0;
            padding: 15px 25px;
            background: white;
            border-radius: 0 0 8px 8px;
            border: 1px solid #e0e0e0;
            margin-bottom: 30px;
        }
        
        .btn {
            border: 1px solid #ddd;
            padding: 10px 24px;
            background: white;
            color: #333;
            cursor: pointer;
            font-weight: 700;
            font-size: 13px;
            border-radius: 5px;
            transition: all 0.3s ease;
            text-decoration: none;
            display: inline-block;
        }
        
        .btn:hover {
            background: #f5f5f5;
            border-color: #999;
        }
        
        .message-alert {
            border: 1px solid #ffc107;
            padding: 15px;
            margin-bottom: 20px;
            background: #fff3cd;
            border-radius: 8px;
            border-left: 4px solid #ffc107;
        }

        .success-notification {
            position: relative;
            background: linear-gradient(135deg, #d4edda 0%, #c3e6cb 100%);
            color: #155724;
            padding: 16px 20px;
            border-radius: 0;
            border: 1px solid #c3e6cb;
            border-left: 4px solid #28a745;
            margin-bottom: 20px;
            animation: slideDown 0.4s ease;
            font-weight: 600;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        @keyframes slideDown {
            from {
                transform: translateY(-100%);
                opacity: 0;
            }
            to {
                transform: translateY(0);
                opacity: 1;
            }
        }

        .success-notification .close-btn {
            background: none;
            border: none;
            color: #155724;
            font-size: 20px;
            cursor: pointer;
            padding: 0 5px;
        }

        .success-notification .close-btn:hover {
            opacity: 0.7;
        }

        /* Modal Styles */
        .modal {
            position: fixed;
            z-index: 1000;
            left: 0;
            top: 0;
            width: 100%;
            height: 100%;
            background: rgba(0, 0, 0, 0.5);
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .modal-content {
            background: white;
            border-radius: 8px;
            border: 1px solid #e0e0e0;
            width: 90%;
            max-width: 700px;
            max-height: 90vh;
            overflow-y: auto;
        }

        .modal-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 20px 25px;
            border-bottom: 1px solid #e0e0e0;
            background: #f8f9fa;
            border-radius: 8px 8px 0 0;
        }

        .modal-header h2 {
            font-size: 20px;
            font-weight: 700;
            color: #333;
            margin: 0;
        }

        .close {
            font-size: 28px;
            font-weight: 700;
            color: #999;
            cursor: pointer;
            transition: color 0.3s ease;
            line-height: 1;
        }

        .close:hover {
            color: #333;
        }

        .modal-body {
            padding: 25px;
        }

        .form-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 20px;
            margin-bottom: 20px;
        }

        .form-group {
            display: flex;
            flex-direction: column;
        }

        .form-group label {
            margin-bottom: 8px;
            font-weight: 600;
            font-size: 13px;
            color: #333;
        }

        .form-group input,
        .form-group textarea,
        .form-group select {
            padding: 10px 12px;
            border: 1px solid #ddd;
            border-radius: 5px;
            font-size: 13px;
            font-family: inherit;
            transition: all 0.2s ease;
        }

        .form-group input:focus,
        .form-group textarea:focus,
        .form-group select:focus {
            outline: none;
            border-color: #2E6F40;
            border: 1px solid #e0e0e0;
        }

        .modal-actions {
            display: flex;
            gap: 15px;
            justify-content: flex-end;
            margin-top: 25px;
            padding-top: 20px;
            border-top: 1px solid #e0e0e0;
        }

        .btn-cancel {
            padding: 10px 24px;
            border: 1px solid #ddd;
            background: white;
            color: #333;
            cursor: pointer;
            font-weight: 600;
            font-size: 13px;
            border-radius: 5px;
            transition: all 0.3s ease;
        }

        .btn-cancel:hover {
            background: #f5f5f5;
            border-color: #999;
        }

        .btn-submit {
            padding: 10px 24px;
            background: linear-gradient(135deg, #2E6F40 0%, #253D2C 100%);
            color: white;
            border: none;
            cursor: pointer;
            font-weight: 600;
            font-size: 13px;
            border-radius: 5px;
            transition: all 0.3s ease;
        }

        .btn-submit:hover {
            border: 1px solid #e0e0e0;
        }

        .button-group {
            display: flex;
            gap: 20px;
            margin: 40px 0;
            padding: 30px;
            background: white;
            border-radius: 8px;
            border: 1px solid #e0e0e0;
        }

        .button-group button {
            padding: 15px 40px;
            font-size: 16px;
            font-weight: 600;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            gap: 10px;
            min-width: 200px;
            justify-content: center;
        }

        .button-group button:first-child {
            background: linear-gradient(135deg, #2E6F40 0%, #253D2C 100%);
            color: white;
        }

        .button-group button:first-child:hover {
            border: 1px solid #e0e0e0;
            transform: translateY(-2px);
        }

        .button-group button:last-child {
            background: linear-gradient(135deg, #2E6F40 0%, #253D2C 100%);
            color: white;
        }

        .button-group button:last-child:hover {
            border: 1px solid #e0e0e0;
            transform: translateY(-2px);
        }
    </style>
</head>
<body>
    <!-- Sidebar Navigation -->
    
    <nav class="navbar">
        <div class="navbar-brand"><i class="fas fa-prescription-bottle-alt"></i> Medicine Inventory & Dispensing</div>
        <div class="navbar-right">
            <a href="../../dashboard.php" class="dashboard-link" title="Dashboard"><i class="fas fa-home"></i> Dashboard</a>
            <a href="#" class="help-link" title="Help"><i class="fas fa-question-circle"></i> Help</a>
            <div class="user-info">
                <button class="user-dropdown-btn" onclick="toggleUserDropdown(event)">
                    <span><?php echo htmlspecialchars($userName); ?></span>
                    <span class="user-badge"><?php echo htmlspecialchars($userRole); ?></span>
                    <i class="fas fa-chevron-down"></i>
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
        
        <div class="page-header">
            <h1 class="page-title">Medicine Inventory & Dispensing</h1>
            <div class="search-filter-group">
                <input type="text" class="search-box" placeholder="[ SEARCH MEDICINE... ]" id="medicineSearch">
                <select class="filter-dropdown" id="statusFilter" onchange="filterMedicines()">
                    <option value="all">[ FILTER: All Categories ? ]</option>
                    <option value="active">Active</option>
                    <option value="lowstock">Low Stock</option>
                    <option value="expired">Expired</option>
                </select>
            </div>
        </div>
        
        <?php if ($message): ?>
            <div class="message-alert">
                <?php echo htmlspecialchars($message['text']); ?>
            </div>
        <?php endif; ?>
        
        <!-- Quick Stats -->
        <?php
        $totalCount = 0;
        $lowStockCount = 0;
        $expiredCount = 0;
        
        foreach ($medicines as $med) {
            $totalCount++;
            $isExpired = $med['status'] !== 'Active' || (strtotime($med['expiration_date'] ?? '2099-01-01') <= time());
            $isLowStock = $med['quantity'] <= $med['low_stock_threshold'];
            
            if ($isExpired) {
                $expiredCount++;
            } elseif ($isLowStock) {
                $lowStockCount++;
            }
        }
        ?>
        <div class="quick-stats">
            QUICK STATS: Total Items: <?php echo $totalCount; ?> | Low Stock Alerts: <?php echo $lowStockCount; ?> | Expired: <span style="color: #dc3545; font-weight: 700;"><?php echo $expiredCount; ?></span>
        </div>
        
        <!-- Tabs -->
        <div class="tabs">
            <button class="tab-btn active" onclick="switchTab(this, 'current-stock')"><i class="fas fa-box"></i> Current Stock</button>
            <button class="tab-btn" onclick="switchTab(this, 'dispensing-logs')"><i class="fas fa-clipboard-list"></i> Dispensing Logs</button>
            <button class="tab-btn" onclick="switchTab(this, 'restock')"><i class="fas fa-exclamation-triangle"></i> Restock</button>
        </div>
        
        <!-- Current Stock Tab -->
        <div id="current-stock" class="tab-content active">
            <div class="inventory-section">
                <div class="section-title">INVENTORY LIST</div>
                
                <div class="table-wrapper">
                <table>
                    <thead>
                        <tr>
                            <th>Item Name</th>
                            <th>Dosage</th>
                            <th>Stock Qty</th>
                            <th>Expiry</th>
                            <th>Status</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <?php foreach ($medicines as $med): 
                            // Extract just the dosage
                            preg_match('/(\d+\.?\d*\s*(?:mg|mcg|g|ml|IU|%))/i', $med['generic_name'], $matches);
                            $dosage = isset($matches[1]) ? trim($matches[1]) : '-';
                            
                            // Determine if medicine is expired
                            $isExpired = $med['status'] !== 'Active' || (strtotime($med['expiration_date'] ?? '2099-01-01') <= time());
                            $isLowStock = $med['quantity'] <= $med['low_stock_threshold'];
                            $statusClass = $isExpired ? 'status-expired' : 'status-ok';
                            $filterStatus = $isExpired ? 'expired' : ($isLowStock ? 'lowstock' : 'active');
                        ?>
                            <tr data-status="<?php echo $filterStatus; ?>" data-medicine="<?php echo htmlspecialchars(strtolower($med['medicine_name'])); ?>">
                                <td><strong><?php echo htmlspecialchars($med['medicine_name']); ?></strong></td>
                                <td><?php echo htmlspecialchars($dosage); ?></td>
                                <td class="<?php echo $isLowStock ? 'status-low' : 'status-ok'; ?>">[ <?php echo (int)$med['quantity']; ?> ]</td>
                                <td><?php echo $med['expiration_date'] ? date('m/Y', strtotime($med['expiration_date'])) : '-'; ?></td>
                                <td class="<?php echo $statusClass; ?>">
                                    <?php echo $isExpired ? '<i class="fas fa-exclamation-triangle"></i> EXPIRED' : htmlspecialchars($med['status']); ?>
                                </td>
                                <td>
                                    <a href="view.php?id=<?php echo $med['id']; ?>" class="action-link">[View History]</a>
                                    <a href="edit.php?id=<?php echo $med['id']; ?>" class="action-link">[Adjust Stock]</a>
                                </td>
                            </tr>
                        <?php endforeach; ?>
                    </tbody>
                </table>
                </div>
            </div>
        </div>
        
        <!-- Dispensing Logs Tab -->
        <div id="dispensing-logs" class="tab-content" style="display: none;">
            <div class="inventory-section">
                <p class="section-title"><i class="fas fa-clipboard-list"></i> Dispensing Logs</p>
                <?php if (empty($dispensingLogs)): ?>
                    <p style="padding: 20px; text-align: center; color: #999;">No dispensing records available.</p>
                <?php else: ?>
                    <div class="table-wrapper">
                        <table>
                            <thead>
                                <tr>
                                    <th>Medicine</th>
                                    <th>Patient Name</th>
                                    <th>Quantity</th>
                                    <th>Dispensing Date</th>
                                    <th>Reason/Notes</th>
                                    <th>Dispensed By</th>
                                </tr>
                            </thead>
                            <tbody>
                                <?php foreach ($dispensingLogs as $log): ?>
                                    <tr>
                                        <td><strong><?php echo htmlspecialchars($log['medicine_name'] ?? 'Unknown'); ?></strong></td>
                                        <td><?php echo htmlspecialchars($log['patient_name'] ?? 'Unknown'); ?></td>
                                        <td><?php echo (int)($log['quantity_dispensed'] ?? 0) . ' ' . htmlspecialchars($log['unit'] ?? ''); ?></td>
                                        <td><?php echo date('m/d/Y H:i', strtotime($log['dispensed_at'])); ?></td>
                                        <td><?php echo htmlspecialchars($log['reason'] ?? '-'); ?></td>
                                        <td><?php echo htmlspecialchars($log['dispensed_by_name'] ?? 'Unknown'); ?></td>
                                    </tr>
                                <?php endforeach; ?>
                            </tbody>
                        </table>
                    </div>
                <?php endif; ?>
            </div>
        </div>
        
        <!-- Restock Tab -->
        <div id="restock" class="tab-content" style="display: none;">
            <div class="inventory-section">
                <p class="section-title"><i class="fas fa-exclamation-triangle"></i> MEDICINES NEEDING RESTOCK (Low Stock Items)</p>
                <?php if (empty($lowStock)): ?>
                    <p style="padding: 20px; text-align: center; color: #999;"><i class="fas fa-check-circle"></i> All medicines are well-stocked!</p>
                <?php else: ?>
                    <div class="table-wrapper">
                        <table>
                            <thead>
                                <tr>
                                    <th>Item Name</th>
                                    <th>Dosage</th>
                                    <th>Current Qty</th>
                                    <th>Threshold</th>
                                    <th>Supplier</th>
                                    <th>Actions</th>
                                </tr>
                            </thead>
                            <tbody>
                                <?php foreach ($lowStock as $med): 
                                    preg_match('/(\d+\.?\d*\s*(?:mg|mcg|g|ml|IU|%))/i', $med['generic_name'], $matches);
                                    $dosage = isset($matches[1]) ? trim($matches[1]) : '-';
                                ?>
                                    <tr data-status="lowstock" data-medicine="<?php echo htmlspecialchars(strtolower($med['medicine_name'])); ?>">
                                        <td><strong><?php echo htmlspecialchars($med['medicine_name']); ?></strong></td>
                                        <td><?php echo htmlspecialchars($dosage); ?></td>
                                        <td class="status-low">[ <?php echo (int)$med['quantity']; ?> ]</td>
                                        <td><?php echo (int)$med['low_stock_threshold']; ?></td>
                                        <td><?php echo htmlspecialchars($med['supplier'] ?? '-'); ?></td>
                                        <td>
                                            <a href="edit.php?id=<?php echo $med['id']; ?>" class="action-link">[Adjust Stock]</a>
                                        </td>
                                    </tr>
                                <?php endforeach; ?>
                            </tbody>
                        </table>
                    </div>
                <?php endif; ?>
            </div>
        </div>
        
        <!-- Action Buttons - Always Visible at Bottom -->
        <div class="button-group">
            <button type="button" class="btn-action" onclick="openAddMedicineModal()"><i class="fas fa-plus"></i> Add New Medicine</button>
            <button type="button" class="btn-action" onclick="generateInventoryReport()"><i class="fas fa-file-pdf"></i> Generate Inventory Report</button>
        </div>
    </div>

    <!-- Add Medicine Modal -->
    <div id="addMedicineModal" class="modal" style="display: none;">
        <div class="modal-content">
            <div class="modal-header">
                <h2><i class="fas fa-plus"></i> Add New Medicine</h2>
                <span class="close" onclick="closeAddMedicineModal()">&times;</span>
            </div>
            <div class="modal-body">
                <form id="addMedicineForm" method="POST" action="add.php">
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
                    <div class="modal-actions">
                        <button type="submit" class="btn-submit"><i class="fas fa-check-circle"></i> Add Medicine</button>
                        <button type="button" class="btn-cancel" onclick="closeAddMedicineModal()">Cancel</button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <script>
        function switchTab(btn, tabId) {
            // Hide all tabs
            document.querySelectorAll('.tab-content').forEach(tab => tab.style.display = 'none');
            
            // Remove active from all buttons
            document.querySelectorAll('.tab-btn').forEach(b => b.classList.remove('active'));
            
            // Show selected tab and mark button as active
            document.getElementById(tabId).style.display = 'block';
            btn.classList.add('active');
        }
        
        function generateReport() {
            alert('Generate Report feature coming soon...');
        }
        
        // Search functionality
        document.getElementById('medicineSearch').addEventListener('keyup', function() {
            filterMedicines();
        });
        
        // Filter functionality
        function filterMedicines() {
            const searchTerm = document.getElementById('medicineSearch').value.toLowerCase();
            const filterStatus = document.getElementById('statusFilter').value;
            const rows = document.querySelectorAll('tbody tr');
            
            rows.forEach(row => {
                const medicineName = row.getAttribute('data-medicine');
                const status = row.getAttribute('data-status');
                
                const matchesSearch = medicineName.includes(searchTerm);
                const matchesFilter = filterStatus === 'all' || status === filterStatus;
                
                row.style.display = (matchesSearch && matchesFilter) ? '' : 'none';
            });
        }

        // Modal Functions
        function openAddMedicineModal() {
            document.getElementById('addMedicineModal').style.display = 'flex';
        }

        function closeAddMedicineModal() {
            document.getElementById('addMedicineModal').style.display = 'none';
            document.getElementById('addMedicineForm').reset();
        }

        function generateInventoryReport() {
            // Build the report table HTML
            const table = document.querySelector('table');
            if (!table) {
                alert('No medicines data available');
                return;
            }
            
            // Find the quantity column index by header text
            const headers = Array.from(table.querySelectorAll('thead th'));
            let quantityIndex = 2; // default fallback for "Stock Qty"
            headers.forEach((header, idx) => {
                if (header.textContent.toLowerCase().includes('qty') || header.textContent.toLowerCase().includes('quantity')) {
                    quantityIndex = idx;
                }
            });
            
            // Clone the table and clean it up for the report
            const reportTable = table.cloneNode(true);
            
            // Remove action column (last column) from header
            const headerCells = reportTable.querySelectorAll('thead tr th');
            if (headerCells.length > 0) {
                headerCells[headerCells.length - 1].remove();
            }
            
            // Remove action column (last column) from all rows
            const rowCells = reportTable.querySelectorAll('tbody tr td:last-child');
            rowCells.forEach(cell => cell.remove());
            
            const tableHTML = reportTable.outerHTML;
            
            // Calculate totals
            const rows = Array.from(table.querySelectorAll('tbody tr'));
            const totalMedicines = rows.length;
            let totalQuantity = 0;
            
            rows.forEach(row => {
                const quantityCell = row.cells[quantityIndex];
                if (quantityCell) {
                    const quantity = parseInt(quantityCell.textContent.trim());
                    if (!isNaN(quantity)) {
                        totalQuantity += quantity;
                    }
                }
            });
            
            // Get current date
            const today = new Date().toLocaleDateString('en-US', { 
                year: 'numeric', 
                month: 'long', 
                day: 'numeric' 
            });
            
            // Store data in localStorage for the template
            localStorage.setItem('inventoryReportDate', today);
            localStorage.setItem('inventoryReportTable', tableHTML);
            localStorage.setItem('inventoryTotalMedicines', totalMedicines);
            localStorage.setItem('inventoryTotalQuantity', totalQuantity);
            
            // Open the template in a new window
            const reportWindow = window.open('inventory_report_template.html', 'InventoryReport', 'width=1000,height=800');
            
            // After a short delay, print the window
            if (reportWindow) {
                reportWindow.onload = function() {
                    reportWindow.print();
                };
            }
        }

        // Close modal when clicking outside
        window.addEventListener('click', function(event) {
            const addMedicineModal = document.getElementById('addMedicineModal');
            if (event.target === addMedicineModal) {
                closeAddMedicineModal();
            }
        });

        // Show success notification if exists
        window.addEventListener('load', function() {
            const container = document.querySelector('.container');
            if (!container) return;
            
            const showMedicineAdded = sessionStorage.getItem('medicineAdded');
            
            if (showMedicineAdded) {
                const notification = document.createElement('div');
                notification.className = 'success-notification';
                notification.innerHTML = `
                    <i class="fas fa-check-circle"></i> Medicine added successfully!
                `;
                container.insertBefore(notification, container.firstChild);
                sessionStorage.removeItem('medicineAdded');
                
                // Auto-remove after 5 seconds
                setTimeout(() => {
                    if (notification.parentElement) {
                        notification.remove();
                    }
                }, 5000);
            }
        });

        // Handle form submission
        document.getElementById('addMedicineForm').addEventListener('submit', function(e) {
            e.preventDefault();
            
            // Get form data
            const formData = new FormData(this);
            
            // Submit via fetch to index.php
            fetch('index.php', {
                method: 'POST',
                body: formData
            })
            .then(response => response.json())
            .then(data => {
                if (data.success) {
                    // Set flag for success notification
                    sessionStorage.setItem('medicineAdded', 'true');
                    // Close modal and reload page
                    closeAddMedicineModal();
                    setTimeout(() => {
                        location.reload();
                    }, 200);
                } else {
                    console.error('Error:', data.message);
                }
            })
            .catch(error => {
                console.error('Error adding medicine:', error);
            });
        });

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
    </script>
</body>
</html>



