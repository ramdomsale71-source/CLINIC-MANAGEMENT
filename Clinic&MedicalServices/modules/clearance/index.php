<?php
/**
 * Module 4: Medical Clearance
 * Nurse creates requests, Doctor approves, Admin views status
 */

session_start();
require_once '../../config/database.php';
require_once '../../config/constants.php';
require_once '../../includes/functions.php';

checkRoleAccess([ROLE_NURSE, ROLE_DOCTOR, ROLE_ADMIN]);

// Get user info
$userName = $_SESSION['full_name'] ?? $_SESSION['username'] ?? 'User';
$userRole = $_SESSION['role'] ?? 'Guest';

$page = isset($_GET['page']) ? (int)$_GET['page'] : 1;
$status = isset($_GET['status']) ? sanitize($_GET['status']) : '';
$itemsPerPage = 10;

// Build query
$query = 'SELECT mc.*, m.full_name as student_name FROM medical_clearance mc 
          LEFT JOIN medical_records m ON mc.student_id = m.student_id WHERE 1=1';
$params = [];

if (!empty($status)) {
    $query .= ' AND mc.clearance_status = ?';
    $params[] = $status;
}

// Count total
$countStmt = $pdo->prepare(str_replace('SELECT mc.*, m.full_name as student_name', 'SELECT COUNT(*) as total', $query));
$countStmt->execute($params);
$totalRecords = $countStmt->fetch()['total'];

$pagination = getPaginationData($totalRecords, $itemsPerPage, $page);

// Get records
$query .= ' ORDER BY mc.created_at DESC LIMIT ? OFFSET ?';
$params[] = $itemsPerPage;
$params[] = $pagination['offset'];

$stmt = $pdo->prepare($query);
$stmt->execute($params);
$clearances = $stmt->fetchAll();

$message = getFlashMessage();
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Medical Clearance - Clinic System</title>
    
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
        }
        
        .add-btn:disabled {
            background: #ccc;
            cursor: not-allowed;
        }
        
        .filter-section {
            background: white;
            padding: 20px;
            border-radius: 8px;
            margin-bottom: 20px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.08);
        }
        
        .filter-buttons {
            display: flex;
            gap: 10px;
        }
        
        .filter-btn {
            padding: 10px 20px;
            border: 1px solid #ddd;
            background: white;
            border-radius: 5px;
            cursor: pointer;
            font-weight: 600;
            transition: all 0.3s ease;
        }
        
        .filter-btn.active {
            background: #2E6F40;
            color: white;
            border-color: #2E6F40;
        }
        
        .filter-btn:hover {
            border-color: #2E6F40;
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
        
        .status-pending {
            background: #fff3cd;
            color: #856404;
        }
        
        .status-approved {
            background: #d4edda;
            color: #155724;
        }
        
        .status-denied {
            background: #f8d7da;
            color: #721c24;
        }
        
        .action-buttons {
            display: flex;
            gap: 10px;
        }
        
        .btn-view,
        .btn-approve,
        .btn-download {
            padding: 6px 12px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            text-decoration: none;
            font-size: 12px;
            font-weight: 600;
        }
        
        .btn-view {
            background: #2E6F40;
            color: white;
        }
        
        .btn-approve {
            background: #28a745;
            color: white;
        }
        
        .btn-download {
            background: #17a2b8;
            color: white;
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
        
        .pagination .active {
            background: #2E6F40;
            color: white;
        }
    </style>
</head>
<body>
    <!-- Sidebar Navigation -->
    
    <nav class="navbar">
        <div class="navbar-brand"><i class="fas fa-check-circle"></i> Medical Clearance</div>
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
    
    <div class="container">
        <?php if ($message): ?>
            <div class="message-alert <?php echo htmlspecialchars($message['type']); ?>">
                <?php echo htmlspecialchars($message['text']); ?>
            </div>
        <?php endif; ?>
        
        <div class="page-header">
            <h1 class="page-title"><i class="fas fa-check-circle"></i> Medical Clearance</h1>
            <?php if (hasRole(ROLE_NURSE)): ?>
                <a href="request.php" class="add-btn">+ Create Request</a>
            <?php endif; ?>
        </div>
        
        <!-- Filter Section -->
        <div class="filter-section">
            <div class="filter-buttons">
                <a href="?status=" class="filter-btn <?php echo empty($status) ? 'active' : ''; ?>">All</a>
                <a href="?status=Pending" class="filter-btn <?php echo $status === 'Pending' ? 'active' : ''; ?>">Pending</a>
                <a href="?status=Approved" class="filter-btn <?php echo $status === 'Approved' ? 'active' : ''; ?>">Approved</a>
                <a href="?status=Denied" class="filter-btn <?php echo $status === 'Denied' ? 'active' : ''; ?>">Denied</a>
            </div>
        </div>
        
        <!-- Records Table -->
        <div class="records-table-container">
            <table>
                <thead>
                    <tr>
                        <th>Control Number</th>
                        <th>Student</th>
                        <th>Requested For</th>
                        <th>Status</th>
                        <th>Issued Date</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <?php if (count($clearances) > 0): ?>
                        <?php foreach ($clearances as $clr): ?>
                            <tr>
                                <td><strong><?php echo htmlspecialchars($clr['control_number']); ?></strong></td>
                                <td><?php echo htmlspecialchars($clr['student_name'] ?? '?'); ?></td>
                                <td><?php echo htmlspecialchars($clr['reason_for_clearance']); ?></td>
                                <td>
                                    <span class="status-badge status-<?php echo strtolower($clr['clearance_status']); ?>">
                                        <?php echo htmlspecialchars($clr['clearance_status']); ?>
                                    </span>
                                </td>
                                <td><?php echo $clr['issued_date'] ? formatDate($clr['issued_date']) : '-'; ?></td>
                                <td>
                                    <div class="action-buttons">
                                        <a href="view.php?id=<?php echo $clr['id']; ?>" class="btn-view">View</a>
                                        <?php if (hasRole(ROLE_DOCTOR) && $clr['clearance_status'] === 'Pending'): ?>
                                            <a href="approve.php?id=<?php echo $clr['id']; ?>" class="btn-approve">Approve</a>
                                        <?php endif; ?>
                                        <?php if ($clr['clearance_status'] === 'Approved'): ?>
                                            <a href="print.php?id=<?php echo $clr['id']; ?>" class="btn-download" target="_blank"><i class="fas fa-download"></i> Print</a>
                                        <?php endif; ?>
                                    </div>
                                </td>
                            </tr>
                        <?php endforeach; ?>
                    <?php else: ?>
                        <tr>
                            <td colspan="6" style="text-align: center; padding: 40px; color: #999;">
                                No clearance records found
                            </td>
                        </tr>
                    <?php endif; ?>
                </tbody>
            </table>
        </div>
    </div>
    <script>
        // User dropdown toggle
        function toggleUserDropdown(event) {
            event.preventDefault();
            const button = event.target.closest('.user-dropdown-btn');
            const menu = document.getElementById('userDropdown');
            const isOpen = menu.classList.contains('open');
            
            if (isOpen) {
                menu.classList.remove('open');
                button.classList.remove('open');
            } else {
                menu.classList.add('open');
                button.classList.add('open');
            }
        }
        
        // Close dropdown when clicking outside
        document.addEventListener('click', function(event) {
            const userInfo = document.querySelector('.user-info');
            if (!userInfo.contains(event.target)) {
                document.getElementById('userDropdown').classList.remove('open');
                document.querySelector('.user-dropdown-btn').classList.remove('open');
            }
        });
    </script>
</body>
</html>

