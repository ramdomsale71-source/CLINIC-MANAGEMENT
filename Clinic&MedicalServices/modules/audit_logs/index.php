<?php
/**
 * Module 6: Activity Logs (Admin Only)
 * View system activity trail for compliance and monitoring
 */

session_start();
require_once '../../config/database.php';
require_once '../../config/constants.php';
require_once '../../includes/functions.php';

checkRoleAccess(ROLE_ADMIN);

// Get user info
$userName = $_SESSION['full_name'] ?? $_SESSION['username'] ?? 'User';
$userRole = $_SESSION['role'] ?? 'Guest';

$page = isset($_GET['page']) ? (int)$_GET['page'] : 1;
$action = isset($_GET['action']) ? sanitize($_GET['action']) : '';
$dateFrom = isset($_GET['date_from']) ? sanitize($_GET['date_from']) : '';
$dateTo = isset($_GET['date_to']) ? sanitize($_GET['date_to']) : '';
$itemsPerPage = 20;

// Build query
$query = 'SELECT al.*, u.full_name, u.username FROM activity_logs al 
          LEFT JOIN users u ON al.user_id = u.id WHERE 1=1';
$params = [];

if (!empty($action)) {
    $query .= ' AND al.action LIKE ?';
    $params[] = "%{$action}%";
}

if (!empty($dateFrom)) {
    $query .= ' AND DATE(al.created_at) >= ?';
    $params[] = $dateFrom;
}

if (!empty($dateTo)) {
    $query .= ' AND DATE(al.created_at) <= ?';
    $params[] = $dateTo;
}

// Count total
$countStmt = $pdo->prepare(str_replace('SELECT al.*, u.full_name, u.username', 'SELECT COUNT(*) as total', $query));
$countStmt->execute($params);
$totalRecords = $countStmt->fetch()['total'];

$pagination = getPaginationData($totalRecords, $itemsPerPage, $page);

// Get records
$query .= ' ORDER BY al.created_at DESC LIMIT ? OFFSET ?';
$params[] = $itemsPerPage;
$params[] = $pagination['offset'];

$stmt = $pdo->prepare($query);
$stmt->execute($params);
$logs = $stmt->fetchAll();

// Get unique actions
$actionStmt = $pdo->prepare('SELECT DISTINCT action FROM activity_logs ORDER BY action');
$actionStmt->execute();
$actions = $actionStmt->fetchAll();
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Activity Logs - Clinic System</title>
    
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    
    <!-- Modern CSS -->
    <link rel="stylesheet" href="../../assets/css/modern-template.css">
    <link rel="stylesheet" href="../../assets/css/style-modern.css">
    
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background: #f5f6fa; color: #333; }
        .navbar { background: linear-gradient(135deg, rgba(21, 128, 61, 0.95) 0%, rgba(22, 101, 52, 0.95) 100%); backdrop-filter: blur(10px); padding: 15px 30px; color: white; display: flex; justify-content: space-between; align-items: center; box-shadow: 0 8px 32px rgba(22, 163, 74, 0.3); position: sticky; top: 0; z-index: 101; min-height: 70px; }
        .navbar-brand { font-size: 22px; font-weight: 700; }
        .navbar-right { display: flex; gap: 20px; align-items: center; }
        .dashboard-link { color: white; text-decoration: none; font-size: 14px; display: flex; align-items: center; gap: 6px; transition: all 0.3s ease; padding: 6px 12px; border-radius: 5px; }
        .dashboard-link:hover { background: rgba(255, 255, 255, 0.2); }
        .help-link { color: white; text-decoration: none; font-size: 14px; display: flex; align-items: center; gap: 6px; transition: all 0.3s ease; padding: 6px 12px; border-radius: 5px; }
        .help-link:hover { background: rgba(255, 255, 255, 0.2); }
        .user-info { position: relative; }
        .user-dropdown-btn { background: none; color: white; border: none; padding: 0; cursor: pointer; text-decoration: none; transition: all 0.3s ease; font-size: 14px; white-space: nowrap; display: flex; align-items: center; gap: 8px; }
        .user-dropdown-btn:hover { color: rgba(255, 255, 255, 0.8); }
        .user-badge { background: rgba(255, 255, 255, 0.3); padding: 5px 12px; border-radius: 20px; font-size: 12px; font-weight: 600; }
        .user-dropdown-menu { position: absolute; top: 100%; right: 0; background: white; border: 1px solid #ddd; border-radius: 5px; box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15); min-width: 180px; margin-top: 5px; display: none; z-index: 1000; }
        .user-dropdown-menu.open { display: block; }
        .user-dropdown-menu a { display: block; padding: 12px 16px; color: #333; text-decoration: none; border-bottom: 1px solid #eee; transition: all 0.3s ease; }
        .user-dropdown-menu a:last-child { border-bottom: none; }
        .user-dropdown-menu a:hover { background: #f5f5f5; color: #16a34a; }
        .logout-btn { background: rgba(255, 255, 255, 0.2); color: white; border: 1px solid rgba(255, 255, 255, 0.5); padding: 8px 16px; border-radius: 5px; cursor: pointer; text-decoration: none; font-weight: 600; }
        .container { max-width: 1200px; margin: 0 auto; padding: 30px 20px; }
        .page-header { margin-bottom: 30px; }
        .page-title { font-size: 28px; font-weight: 700; }
        .filter-section { background: white; padding: 20px; border-radius: 8px; margin-bottom: 20px; box-shadow: 0 2px 10px rgba(0, 0, 0, 0.08); }
        .filter-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 15px; }
        .form-group { display: flex; flex-direction: column; }
        .form-group label { margin-bottom: 5px; font-weight: 600; font-size: 12px; }
        .form-group input, .form-group select { padding: 10px; border: 1px solid #ddd; border-radius: 5px; }
        .filter-buttons { display: flex; gap: 10px; margin-top: 15px; }
        .filter-btn { padding: 10px 20px; background: #2E6F40; color: white; border: none; border-radius: 5px; cursor: pointer; font-weight: 600; }
        .filter-btn.reset { background: #eee; color: #333; }
        .records-table { background: white; border-radius: 8px; overflow: hidden; box-shadow: 0 2px 10px rgba(0, 0, 0, 0.08); }
        table { width: 100%; border-collapse: collapse; }
        th { background: #f8f9fa; padding: 15px; text-align: left; font-weight: 600; border-bottom: 2px solid #eee; font-size: 13px; }
        td { padding: 15px; border-bottom: 1px solid #eee; font-size: 13px; }
        tr:hover { background: #f9f9f9; }
        .action-badge { display: inline-block; background: #e8f4f8; color: #0c5460; padding: 3px 8px; border-radius: 3px; font-weight: 600; }
        .pagination { display: flex; justify-content: center; gap: 10px; margin-top: 20px; padding-bottom: 20px; }
        .pagination a, .pagination span { padding: 8px 12px; border: 1px solid #ddd; border-radius: 5px; cursor: pointer; text-decoration: none; color: #2E6F40; }
        .pagination .active { background: #2E6F40; color: white; }
    </style>
</head>
<body>
    <!-- Sidebar Navigation -->
    
    <nav class="navbar">
        <div class="navbar-brand"><i class="fas fa-file-alt"></i> Activity Logs</div>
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
        <div class="page-header">
            <h1 class="page-title"><i class="fas fa-file-alt"></i> System Activity Logs</h1>
            <p style="color: #666; margin-top: 10px;">View all system activities for compliance and monitoring</p>
        </div>
        
        <!-- Filter Section -->
        <div class="filter-section">
            <form method="GET">
                <div class="filter-grid">
                    <div class="form-group">
                        <label>Action</label>
                        <select name="action">
                            <option value="">All Actions</option>
                            <?php foreach ($actions as $act): ?>
                                <option value="<?php echo htmlspecialchars($act['action']); ?>" <?php echo $action === $act['action'] ? 'selected' : ''; ?>>
                                    <?php echo htmlspecialchars($act['action']); ?>
                                </option>
                            <?php endforeach; ?>
                        </select>
                    </div>
                    <div class="form-group">
                        <label>From Date</label>
                        <input type="date" name="date_from" value="<?php echo htmlspecialchars($dateFrom); ?>">
                    </div>
                    <div class="form-group">
                        <label>To Date</label>
                        <input type="date" name="date_to" value="<?php echo htmlspecialchars($dateTo); ?>">
                    </div>
                </div>
                <div class="filter-buttons">
                    <button type="submit" class="filter-btn"><i class="fas fa-search"></i> Filter</button>
                    <a href="index.php" class="filter-btn reset">Reset</a>
                </div>
            </form>
        </div>
        
        <!-- Logs Table -->
        <div class="records-table">
            <table>
                <thead>
                    <tr>
                        <th>Timestamp</th>
                        <th>User</th>
                        <th>Action</th>
                        <th>Description</th>
                        <th>IP Address</th>
                    </tr>
                </thead>
                <tbody>
                    <?php if (count($logs) > 0): ?>
                        <?php foreach ($logs as $log): ?>
                            <tr>
                                <td><?php echo formatDateTime($log['created_at']); ?></td>
                                <td><strong><?php echo htmlspecialchars($log['full_name'] ?? $log['username'] ?? 'System'); ?></strong></td>
                                <td><span class="action-badge"><?php echo htmlspecialchars($log['action']); ?></span></td>
                                <td><?php echo htmlspecialchars(substr($log['description'] ?? '', 0, 60)); ?></td>
                                <td><?php echo htmlspecialchars($log['ip_address']); ?></td>
                            </tr>
                        <?php endforeach; ?>
                    <?php else: ?>
                        <tr>
                            <td colspan="5" style="text-align: center; padding: 40px; color: #999;">
                                No activity logs found
                            </td>
                        </tr>
                    <?php endif; ?>
                </tbody>
            </table>
        </div>
        
        <!-- Pagination -->
        <div class="pagination">
            <?php for ($i = 1; $i <= $pagination['total_pages']; $i++): ?>
                <?php if ($i === $page): ?>
                    <span class="active"><?php echo $i; ?></span>
                <?php else: ?>
                    <a href="?page=<?php echo $i; ?>&action=<?php echo urlencode($action); ?>&date_from=<?php echo urlencode($dateFrom); ?>&date_to=<?php echo urlencode($dateTo); ?>"><?php echo $i; ?></a>
                <?php endif; ?>
            <?php endfor; ?>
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

