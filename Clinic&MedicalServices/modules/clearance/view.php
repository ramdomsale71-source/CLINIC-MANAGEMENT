<?php
/**
 * Module 4: View and Approve Clearance
 */

session_start();
require_once '../../config/database.php';
require_once '../../config/constants.php';
require_once '../../includes/functions.php';

checkRoleAccess([ROLE_NURSE, ROLE_DOCTOR, ROLE_ADMIN]);

// Get user info
$userName = $_SESSION['full_name'] ?? $_SESSION['username'] ?? 'User';
$userRole = $_SESSION['role'] ?? 'Guest';

$id = isset($_GET['id']) ? (int)$_GET['id'] : 0;

try {
    $stmt = $pdo->prepare('
        SELECT mc.*, m.full_name as student_name, m.student_id
        FROM medical_clearance mc
        LEFT JOIN medical_records m ON mc.student_id = m.student_id
        WHERE mc.id = ?
    ');
    $stmt->execute([$id]);
    $clearance = $stmt->fetch();
    
    if (!$clearance) {
        die('Clearance record not found');
    }
} catch (PDOException $e) {
    die('Database error');
}

$error = '';
$success = '';

// Doctor approval/denial
if ($_SERVER['REQUEST_METHOD'] === 'POST' && hasRole(ROLE_DOCTOR)) {
    $action = sanitize($_POST['action'] ?? '');
    $remarks = sanitize($_POST['remarks'] ?? '');
    
    if ($action === 'approve' || $action === 'deny') {
        try {
            $status = $action === 'approve' ? 'Approved' : 'Denied';
            $issuedDate = $action === 'approve' ? date('Y-m-d') : null;
            
            $stmt = $pdo->prepare('
                UPDATE medical_clearance 
                SET clearance_status = ?, approved_by = ?, issued_date = ?, remarks = ?, updated_at = NOW()
                WHERE id = ?
            ');
            $stmt->execute([$status, $_SESSION['user_id'], $issuedDate, $remarks, $id]);
            
            logActivity($_SESSION['user_id'], 'APPROVE_CLEARANCE', $action . ' clearance request', $pdo);
            
            // Refresh data
            $stmt = $pdo->prepare('
                SELECT mc.*, m.full_name as student_name
                FROM medical_clearance mc
                LEFT JOIN medical_records m ON mc.student_id = m.student_id
                WHERE mc.id = ?
            ');
            $stmt->execute([$id]);
            $clearance = $stmt->fetch();
            
            $success = 'Clearance has been ' . $status;
        } catch (PDOException $e) {
            $error = 'Error: ' . $e->getMessage();
        }
    }
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>View Clearance - Clinic System</title>
    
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
        .user-dropdown-btn .chevron {
            font-size: 12px;
            transition: transform 0.3s ease;
        }
        .user-dropdown-btn.open .chevron {
            transform: rotate(180deg);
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
        .logout-btn { background: rgba(255, 255, 255, 0.2); color: white; border: none; padding: 8px 16px; border-radius: 5px; cursor: pointer; text-decoration: none; }
        .container { max-width: 900px; margin: 0 auto; padding: 30px 20px; }
        .info-card { background: white; padding: 25px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0, 0, 0, 0.08); margin-bottom: 20px; }
        .card-title { font-size: 18px; font-weight: 600; margin-bottom: 20px; padding-bottom: 10px; border-bottom: 2px solid #2E6F40; }
        .info-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(250px, 1fr)); gap: 20px; }
        .info-item { padding-bottom: 15px; }
        .info-label { font-weight: 600; color: #666; font-size: 12px; text-transform: uppercase; margin-bottom: 5px; }
        .info-value { font-size: 16px; color: #333; }
        .status-badge { display: inline-block; padding: 5px 10px; border-radius: 20px; font-size: 12px; font-weight: 600; }
        .status-pending { background: #fff3cd; color: #856404; }
        .status-approved { background: #d4edda; color: #155724; }
        .status-denied { background: #f8d7da; color: #721c24; }
        .form-group { margin-bottom: 20px; }
        .form-group label { display: block; margin-bottom: 8px; font-weight: 600; }
        .form-group textarea { width: 100%; padding: 12px; border: 1px solid #ddd; border-radius: 5px; font-size: 14px; font-family: inherit; resize: vertical; min-height: 80px; }
        .form-actions { display: flex; gap: 15px; justify-content: flex-end; margin-top: 30px; }
        .btn { padding: 10px 20px; border: none; border-radius: 5px; cursor: pointer; font-weight: 600; text-decoration: none; }
        .btn-approve { background: #28a745; color: white; }
        .btn-deny { background: #dc3545; color: white; }
        .btn-back { background: #eee; color: #333; }
        .btn-print { background: #2E6F40; color: white; }
        .message { padding: 15px; border-radius: 5px; margin-bottom: 20px; }
        .message.success { background: #d4edda; color: #155724; }
        .message.error { background: #f8d7da; color: #721c24; }
        .page-header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 30px; }
        @media print { .navbar, .form-actions, .btn { display: none; } }
    </style>
</head>
<body>
    <nav class="navbar">
        <div class="navbar-brand"><i class="fas fa-hospital-alt"></i> Medical Clearance Details</div>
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
        <a href="index.php" style="color: #2E6F40; text-decoration: none; font-weight: 600;">← Back</a>
    </div>
    
    <div class="container">
        <div class="page-header">
            <h1><?php echo htmlspecialchars($clearance['student_name'] ?? 'Unknown'); ?></h1>
            <button onclick="performPrint()" class="btn btn-print"><i class="fas fa-print"></i> Print</button>
        </div>
        
        <?php if ($error): ?><div class="message error"><?php echo htmlspecialchars($error); ?></div><?php endif; ?>
        <?php if ($success): ?><div class="message success"><?php echo htmlspecialchars($success); ?></div><?php endif; ?>
        
        <!-- Clearance Information -->
        <div class="info-card">
            <div class="card-title">Clearance Information</div>
            <div class="info-grid">
                <div class="info-item">
                    <div class="info-label">Control Number</div>
                    <div class="info-value"><?php echo htmlspecialchars($clearance['control_number']); ?></div>
                </div>
                <div class="info-item">
                    <div class="info-label">Student ID</div>
                    <div class="info-value"><?php echo htmlspecialchars($clearance['student_id']); ?></div>
                </div>
                <div class="info-item">
                    <div class="info-label">Reason for Clearance</div>
                    <div class="info-value"><?php echo htmlspecialchars($clearance['reason_for_clearance']); ?></div>
                </div>
                <div class="info-item">
                    <div class="info-label">Status</div>
                    <div class="info-value">
                        <span class="status-badge status-<?php echo strtolower($clearance['clearance_status']); ?>">
                            <?php echo htmlspecialchars($clearance['clearance_status']); ?>
                        </span>
                    </div>
                </div>
                <div class="info-item">
                    <div class="info-label">Issued Date</div>
                    <div class="info-value"><?php echo $clearance['issued_date'] ? formatDate($clearance['issued_date']) : '-'; ?></div>
                </div>
                <div class="info-item">
                    <div class="info-label">Expiry Date</div>
                    <div class="info-value"><?php echo $clearance['expiry_date'] ? formatDate($clearance['expiry_date']) : '-'; ?></div>
                </div>
            </div>
        </div>
        
        <!-- Doctor Approval Section -->
        <?php if (hasRole(ROLE_DOCTOR) && $clearance['clearance_status'] === 'Pending'): ?>
            <div class="info-card">
                <div class="card-title">Doctor's Decision</div>
                <form method="POST">
                    <div class="form-group">
                        <label for="remarks">Remarks (Optional)</label>
                        <textarea id="remarks" name="remarks" placeholder="Add any remarks..."></textarea>
                    </div>
                    <div class="form-actions">
                        <a href="index.php" class="btn btn-back">Cancel</a>
                        <button type="submit" name="action" value="deny" class="btn btn-deny"><i class="fas fa-times-circle"></i> Deny</button>
                        <button type="submit" name="action" value="approve" class="btn btn-approve"><i class="fas fa-check-circle"></i> Approve</button>
                    </div>
                </form>
            </div>
        <?php endif; ?>
    </div>
    <script>
        function performPrint() {
            setTimeout(() => {
                window.print();
            }, 100);
        }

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

