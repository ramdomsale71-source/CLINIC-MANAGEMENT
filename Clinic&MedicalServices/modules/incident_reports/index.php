<?php
/**
 * Incident Reports Module - List View
 * View and manage all incident reports
 */

session_start();
require_once '../../config/database.php';
require_once '../../config/constants.php';
require_once '../../includes/functions.php';

checkRoleAccess([ROLE_NURSE, ROLE_DOCTOR]);

// Get user info
$userName = $_SESSION['full_name'] ?? $_SESSION['username'] ?? 'User';
$userRole = $_SESSION['role'] ?? 'Guest';

$message = getFlashMessage();
$incidents = [];
$totalCount = 0;

// Pagination
$page = isset($_GET['page']) ? (int)$_GET['page'] : 1;
$perPage = 10;
$offset = ($page - 1) * $perPage;

try {
    // Get total count
    $countStmt = $pdo->query("SELECT COUNT(*) FROM incident_reports");
    $totalCount = $countStmt->fetchColumn();
    
    // Get incidents
    $stmt = $pdo->prepare("
        SELECT ir.*, u.full_name as reporter_name
        FROM incident_reports ir
        LEFT JOIN users u ON ir.filed_by = u.id
        ORDER BY ir.created_at DESC
        LIMIT ? OFFSET ?
    ");
    $stmt->execute([$perPage, $offset]);
    $incidents = $stmt->fetchAll();
} catch (PDOException $e) {
    $incidents = [];
}

$totalPages = ceil($totalCount / $perPage);
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Incident Reports - Clinic System</title>
    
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
            margin-bottom: 25px;
            padding-bottom: 15px;
            border-bottom: 2px solid #e0e0e0;
        }
        
        .header-actions {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
        }
        
        .btn-new {
            background: linear-gradient(135deg, #2E6F40 0%, #253D2C 100%);
            color: white;
            padding: 12px 25px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-weight: 600;
            text-decoration: none;
            display: inline-block;
            transition: all 0.3s ease;
        }
        
        .btn-new:hover {
            box-shadow: 0 4px 12px rgba(102, 126, 234, 0.4);
        }
        
        .success-message {
            background: #d4edda;
            color: #155724;
            padding: 15px;
            border-radius: 5px;
            margin-bottom: 20px;
            border-left: 4px solid #c3e6cb;
        }
        
        .incidents-table {
            width: 100%;
            border-collapse: collapse;
            background: white;
            border-radius: 8px;
            overflow: hidden;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
        }
        
        .incidents-table thead {
            background: #f8f9fa;
        }
        
        .incidents-table th {
            padding: 15px;
            text-align: left;
            font-weight: 700;
            font-size: 13px;
            color: #333;
            border-bottom: 2px solid #e0e0e0;
            text-transform: uppercase;
        }
        
        .incidents-table td {
            padding: 15px;
            border-bottom: 1px solid #e0e0e0;
            font-size: 13px;
        }
        
        .incidents-table tbody tr:hover {
            background: #f9fafb;
        }

        .incidents-table tbody tr.newest-record {
            background: #e8f5e9 !important;
            border-left: 4px solid #4caf50;
        }

        .incidents-table tbody tr.newest-record:hover {
            background: #d4edda !important;
        }
        
        .date-cell {
            font-weight: 600;
            color: #2E6F40;
        }
        
        .student-cell {
            font-weight: 500;
            color: #333;
        }
        
        .injury-badge {
            display: inline-block;
            padding: 6px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
        }
        
        .injury-severe {
            background: #f8d7da;
            color: #721c24;
        }
        
        .injury-moderate {
            background: #fff3cd;
            color: #856404;
        }
        
        .injury-minor {
            background: #d1ecf1;
            color: #0c5460;
        }
        
        .action-link {
            color: #2E6F40;
            text-decoration: none;
            font-weight: 600;
            margin-right: 10px;
        }
        
        .action-link:hover {
            text-decoration: underline;
        }
        
        .empty-state {
            text-align: center;
            padding: 60px 20px;
            background: white;
            border-radius: 8px;
            color: #999;
        }
        
        .empty-state p {
            margin-bottom: 20px;
        }
        
        .pagination {
            display: flex;
            justify-content: center;
            gap: 10px;
            margin-top: 30px;
        }
        
        .pagination a,
        .pagination span {
            padding: 8px 15px;
            border: 1px solid #ddd;
            border-radius: 5px;
            text-decoration: none;
            color: #2E6F40;
            font-weight: 600;
        }
        
        .pagination a:hover {
            background: #2E6F40;
            color: white;
        }
        
        .pagination .active {
            background: #2E6F40;
            color: white;
            border-color: #2E6F40;
        }
    </style>
</head>
<body>
    <!-- Sidebar Navigation -->
    
    <nav class="navbar">
        <div class="navbar-brand"><i class="fas fa-hospital-alt"></i> Campus Clinic Admin</div>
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
        
        <div class="header-actions">
            <h1 class="page-title"><i class="fas fa-exclamation-triangle"></i> Health Incident & Accident Reports</h1>
            <button type="button" onclick="openAddReportModal()" class="btn-new">[+ NEW REPORT]</button>
        </div>
        
        <?php if ($message): ?>
            <div class="success-message">
                <?php echo htmlspecialchars($message['text']); ?>
            </div>
        <?php endif; ?>
        
        <?php if (!empty($incidents)): ?>
            <table class="incidents-table">
                <thead>
                    <tr>
                        <th>Date & Time</th>
                        <th>Student Name</th>
                        <th>Location</th>
                        <th>Nature of Injury</th>
                        <th>Reported By</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <?php foreach ($incidents as $key => $incident): ?>
                    <tr <?php echo $key === 0 ? 'class="newest-record"' : ''; ?> >
                        <td class="date-cell">
                            <?php echo date('M d, Y', strtotime($incident['date_of_incident'])); ?><br>
                            <span style="font-size: 12px; font-weight: normal; color: #666;">
                                <?php echo date('h:i A', strtotime($incident['time_of_incident'])); ?>
                            </span>
                        </td>
                        <td class="student-cell"><?php echo htmlspecialchars($incident['student_name']); ?></td>
                        <td><?php echo htmlspecialchars($incident['location']); ?></td>
                        <td>
                            <span class="injury-badge injury-moderate">
                                <?php echo htmlspecialchars($incident['nature_of_injury']); ?>
                            </span>
                        </td>
                        <td><?php echo htmlspecialchars($incident['reporter_name'] ?? $incident['reported_by_witness']); ?></td>
                        <td>
                            <a href="view.php?id=<?php echo $incident['id']; ?>" class="action-link">[View Details]</a>
                        </td>
                    </tr>
                    <?php endforeach; ?>
                </tbody>
            </table>
            
            <?php if ($totalPages > 1): ?>
            <div class="pagination">
                <?php if ($page > 1): ?>
                    <a href="?page=1">« First</a>
                    <a href="?page=<?php echo $page - 1; ?>">‹ Prev</a>
                <?php endif; ?>
                
                <?php for ($i = max(1, $page - 2); $i <= min($totalPages, $page + 2); $i++): ?>
                    <?php if ($i == $page): ?>
                        <span class="active"><?php echo $i; ?></span>
                    <?php else: ?>
                        <a href="?page=<?php echo $i; ?>"><?php echo $i; ?></a>
                    <?php endif; ?>
                <?php endfor; ?>
                
                <?php if ($page < $totalPages): ?>
                    <a href="?page=<?php echo $page + 1; ?>">Next ›</a>
                    <a href="?page=<?php echo $totalPages; ?>">Last »</a>
                <?php endif; ?>
            </div>
            <?php endif; ?>
        <?php else: ?>
            <div class="empty-state">
                <p style="font-size: 48px; margin-bottom: 10px;"><i class="fas fa-clipboard-list" style="font-size: 48px; color: #2E6F40;"></i></p>
                <p>No incident reports found</p>
            </div>
        <?php endif; ?>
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

        // Smooth Modal Popup for Add Report
        function openAddReportModal() {
            const modal = document.getElementById('addReportModal');
            const iframe = document.getElementById('addReportIframe');
            
            // Set iframe source to add.php
            iframe.src = 'add.php?iframe=1';
            
            // Show modal with animation
            modal.style.display = 'flex';
            setTimeout(() => modal.classList.add('active'), 10);
        }

        function closeAddReportModal() {
            const modal = document.getElementById('addReportModal');
            modal.classList.remove('active');
            setTimeout(() => {
                modal.style.display = 'none';
                document.getElementById('addReportIframe').src = '';
            }, 300);
        }

        // Close modal when clicking outside
        document.getElementById('addReportModal').addEventListener('click', function(e) {
            if (e.target === this) {
                closeAddReportModal();
            }
        });
    </script>

    <!-- Add Report Modal -->
    <div id="addReportModal" class="smooth-modal">
        <div class="smooth-modal-content">
            <button class="modal-close-x" onclick="closeAddReportModal()"><i class="fas fa-times"></i></button>
            <iframe id="addReportIframe" class="modal-iframe" frameborder="0"></iframe>
        </div>
    </div>

    <style>
        .smooth-modal {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0, 0, 0, 0);
            display: none;
            align-items: center;
            justify-content: center;
            z-index: 2000;
            transition: background 0.3s ease;
        }

        .smooth-modal.active {
            background: rgba(0, 0, 0, 0.6);
        }

        .smooth-modal-content {
            background: white;
            border-radius: 8px;
            width: 90%;
            max-width: 900px;
            height: 85vh;
            max-height: 85vh;
            position: relative;
            box-shadow: 0 10px 40px rgba(0, 0, 0, 0.2);
            animation: slideUpSmooth 0.3s cubic-bezier(0.34, 1.56, 0.64, 1);
            overflow: hidden;
        }

        .smooth-modal.active .smooth-modal-content {
            animation: slideUpSmooth 0.3s cubic-bezier(0.34, 1.56, 0.64, 1);
        }

        @keyframes slideUpSmooth {
            from {
                transform: translateY(50px) scale(0.95);
                opacity: 0;
            }
            to {
                transform: translateY(0) scale(1);
                opacity: 1;
            }
        }

        .modal-close-x {
            position: absolute;
            top: 15px;
            right: 15px;
            background: rgba(46, 111, 64, 0.9);
            color: white;
            border: none;
            width: 40px;
            height: 40px;
            border-radius: 50%;
            font-size: 20px;
            cursor: pointer;
            z-index: 2001;
            display: flex;
            align-items: center;
            justify-content: center;
            transition: all 0.2s ease;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.15);
        }

        .modal-close-x:hover {
            background: rgba(46, 111, 64, 1);
            transform: scale(1.1);
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.25);
        }

        .modal-iframe {
            width: 100%;
            height: 100%;
            border: none;
        }

        @media (max-width: 768px) {
            .smooth-modal-content {
                width: 95%;
                height: 90vh;
            }
        }
    </style>
</body>
</html>

