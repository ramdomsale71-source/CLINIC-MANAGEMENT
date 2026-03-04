<?php
/**
 * Main Dashboard
 * Role-based Dashboard for different user types
 */

// Set timezone to Philippines
date_default_timezone_set('Asia/Manila');

// Start session and check authentication
session_start();
require_once 'config/database.php';
require_once 'config/constants.php';
require_once 'includes/functions.php';

// Check authentication
if (!isLoggedIn()) {
    header('Location: auth/login.php');
    exit();
}

$userRole = getUserRole();
$userName = $_SESSION['full_name'] ?? $_SESSION['username'] ?? 'User';
$message = getFlashMessage();

// Get dashboard statistics
$stats = [
    'total_incidents' => 0,
    'incidents_today' => 0,
    'clearances_issued' => 0,
    'medical_records' => 0
];

try {
    // Get total incidents
    $stmt = $pdo->query("SELECT COUNT(*) FROM incident_reports");
    $stats['total_incidents'] = $stmt->fetchColumn();
    
    // Get incidents today
    $stmt = $pdo->query("SELECT COUNT(*) FROM incident_reports WHERE DATE(created_at) = CURDATE()");
    $stats['incidents_today'] = $stmt->fetchColumn();
    
    // Get clearances issued
    $stmt = $pdo->query("SELECT COUNT(*) FROM medical_clearances");
    $stats['clearances_issued'] = $stmt->fetchColumn();
    
    // Get medical records
    $stmt = $pdo->query("SELECT COUNT(*) FROM medical_records");
    $stats['medical_records'] = $stmt->fetchColumn();
} catch (PDOException $e) {
    // Stats unavailable
}

// Get recent incidents
$recent_incidents = [];
try {
    $stmt = $pdo->query("
        SELECT id, student_name, nature_of_injury, date_of_incident, created_at 
        FROM incident_reports
        ORDER BY created_at DESC 
        LIMIT 5
    ");
    $recent_incidents = $stmt->fetchAll();
} catch (PDOException $e) {
    // Recent incidents unavailable
}

// Get greeting based on time of day
$hour = (int)date('H');
if ($hour < 12) {
    $greeting = "Good Morning";
} elseif ($hour < 17) {
    $greeting = "Good Afternoon";
} else {
    $greeting = "Good Evening";
}
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard - Clinic & Medical Services System</title>
    
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    
    <!-- Modern CSS -->
    <link rel="stylesheet" href="assets/css/modern-template.css">
    <link rel="stylesheet" href="assets/css/style-modern.css">
    
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        * { 
            font-family: 'Inter', sans-serif;
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        :root {
            --space-1: 4px;
            --space-2: 8px;
            --space-3: 12px;
            --space-4: 16px;
            --space-5: 20px;
            --space-6: 24px;
            --space-8: 32px;
            --space-10: 40px;
            --space-12: 48px;
            --primary: #16a34a;
            --primary-dark: #15803d;
        }
        
        body { 
            background-color: #f0fdf4;
            font-size: 14px;
            line-height: 1.5;
            color: #1f2937;
        }
        
        .navbar {
            background: linear-gradient(135deg, #16a34a 0%, #15803d 100%);
            padding: 16px 32px;
            color: white;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 4px 12px rgba(22, 163, 74, 0.2);
            position: sticky;
            top: 0;
            z-index: 101;
            min-height: 64px;
        }
        
        .navbar-brand {
            font-size: 18px;
            font-weight: 700;
            display: flex;
            align-items: center;
            gap: 12px;
        }
        
        .navbar-right {
            display: flex;
            align-items: center;
            gap: 20px;
        }
        
        .dashboard-link {
            color: white;
            text-decoration: none;
            font-size: 14px;
            display: flex;
            align-items: center;
            gap: 6px;
            transition: all 0.3s ease;
        }

        .dashboard-link:hover {
            opacity: 0.8;
        }

        .help-link {
            color: white;
            text-decoration: none;
            font-size: 14px;
            display: flex;
            align-items: center;
            gap: 6px;
            transition: all 0.3s ease;
        }

        .help-link:hover {
            opacity: 0.8;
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
            opacity: 0.8;
        }
        
        .user-dropdown-btn .chevron {
            font-size: 12px;
            transition: transform 0.3s ease;
        }
        
        .user-dropdown-btn.open .chevron {
            transform: rotate(180deg);
        }
        
        .user-dropdown-menu {
            position: absolute;
            top: 100%;
            right: 0;
            background: white;
            border: 1px solid #e5e7eb;
            border-radius: 8px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
            min-width: 180px;
            margin-top: 8px;
            display: none;
            z-index: 1000;
            overflow: hidden;
        }
        
        .user-dropdown-menu.open {
            display: block;
        }
        
        .user-dropdown-menu a {
            display: block;
            padding: 12px 16px;
            color: #374151;
            text-decoration: none;
            border-bottom: 1px solid #f3f4f6;
            transition: all 0.3s ease;
            font-size: 14px;
        }
        
        .user-dropdown-menu a:last-child {
            border-bottom: none;
        }
        
        .user-dropdown-menu a:hover {
            background: #f9fafb;
            color: #16a34a;
        }
        
        .user-badge {
            background: rgba(255, 255, 255, 0.25);
            padding: 4px 10px;
            border-radius: 12px;
            font-size: 11px;
            font-weight: 600;
            text-transform: uppercase;
        }
        
        .logout-btn {
            background: rgba(255, 255, 255, 0.2);
            color: white;
            border: 1px solid rgba(255, 255, 255, 0.4);
            padding: 8px 16px;
            border-radius: 6px;
            cursor: pointer;
            text-decoration: none;
            transition: all 0.3s ease;
            font-size: 14px;
            white-space: nowrap;
        }
        
        .logout-btn:hover {
            background: rgba(255, 255, 255, 0.3);
        }

        .container {
            max-width: 1280px;
            margin: 0 auto;
            padding: 32px;
        }
        
        .dashboard-header {
            margin-bottom: 32px;
        }
        
        .dashboard-header h1 {
            font-size: 28px;
            font-weight: 700;
            margin-bottom: 8px;
            color: #1f2937;
        }
        
        .dashboard-header p {
            color: #6b7280;
            font-size: 14px;
        }

        /* Module Cards using Step Arrow style */
        .modules-section {
            margin-bottom: 32px;
        }

        .modules-section h2 {
            font-size: 18px;
            font-weight: 700;
            margin-bottom: 20px;
            color: #1f2937;
        }

        .dashboard-grid {
            display: grid;
            grid-template-columns: repeat(5, 1fr);
            gap: 12px;
            margin-bottom: 32px;
        }

        .module-card {
            position: relative;
            background: #22c55e;
            clip-path: polygon(0% 0%, 88% 0%, 100% 50%, 88% 100%, 0% 100%, 5% 50%);
            cursor: pointer;
            transition: all 0.3s ease;
            padding: 4px 2px;
            font-size: 10px;
            font-weight: 600;
            min-height: 65px;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            text-decoration: none;
            color: white;
            text-align: center;
            gap: 8px;
        }

        .module-card:hover:not(.active):not(.disabled) {
            background: #16a34a;
        }

        .module-card.active {
            background: #16a34a;
            color: white;
        }

        .module-card.first-card {
            clip-path: polygon(0% 0%, 88% 0%, 100% 50%, 88% 100%, 0% 100%);
        }

        .module-card.last-card {
            clip-path: polygon(0% 0%, 88% 0%, 100% 50%, 88% 100%, 0% 100%, 5% 50%);
        }

        .module-card.disabled {
            opacity: 0.5;
            cursor: not-allowed;
            pointer-events: none;
        }

        .module-icon {
            font-size: 14px;
            color: white;
        }

        .module-card.active .module-icon {
            color: white;
        }

        .module-title {
            font-weight: 700;
            font-size: 13px;
            line-height: 1.4;
        }

        .module-description {
            font-size: 12px;
            color: #6b7280;
            display: none;
            line-height: 1.4;
        }

        .access-badge {
            display: inline-block;
            font-size: 10px;
            font-weight: 600;
            text-transform: uppercase;
            padding: 4px 8px;
            background: #f0fdf4;
            color: #16a34a;
            border-radius: 4px;
        }

        .module-card.active .access-badge {
            background: rgba(255, 255, 255, 0.25);
            color: white;
        }

        /* Stats Section */
        .dashboard-wrapper {
            display: grid;
            grid-template-columns: 1fr;
            gap: 24px;
        }

        .sidebar-section {
            background: white;
            border: 1px solid #e5e7eb;
            border-radius: 8px;
            overflow: hidden;
        }

        .sidebar-section h3 {
            background: linear-gradient(135deg, #16a34a 0%, #15803d 100%);
            color: white;
            padding: 12px 16px;
            margin: 0;
            font-size: 13px;
            font-weight: 600;
        }

        .sidebar-section-content {
            padding: 16px;
        }

        .stats-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 12px;
        }

        .stat-card {
            background: #f0fdf4;
            padding: 14px;
            border: 1px solid #e5e7eb;
            border-radius: 6px;
            text-align: center;
            transition: all 0.3s ease;
        }

        .stat-card:hover {
            border-color: #16a34a;
            background: #dcfce7;
        }

        .stat-number {
            font-size: 24px;
            font-weight: 700;
            color: #16a34a;
            margin: 4px 0;
        }

        .stat-label {
            font-size: 11px;
            color: #6b7280;
            text-transform: uppercase;
            font-weight: 600;
        }

        /* Card Styling */
        .card {
            background: white;
            border: 1px solid #e5e7eb;
            border-radius: 8px;
            overflow: hidden;
            box-shadow: 0 1px 3px rgba(0, 0, 0, 0.06);
            margin-top: 20px;
        }

        .card-header {
            background: linear-gradient(135deg, #16a34a 0%, #15803d 100%);
            padding: 12px 16px;
            color: white;
            border-bottom: none;
        }

        .card-header h3 {
            margin: 0;
            font-size: 14px;
            font-weight: 600;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .card-body {
            padding: 16px;
        }

        .btn-sm {
            padding: 6px 12px;
            font-size: 12px;
            background: #16a34a;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 4px;
            transition: all 0.2s;
        }

        .btn-sm:hover {
            background: #15803d;
        }

        /* Message Alert */
        .message-alert {
            padding: 12px 16px;
            border-radius: 6px;
            margin-bottom: 16px;
            font-size: 13px;
            border-left: 4px solid;
        }

        .message-alert.success {
            background: #dcfce7;
            color: #166534;
            border-left-color: #16a34a;
        }

        .message-alert.error {
            background: #fee2e2;
            color: #991b1b;
            border-left-color: #dc2626;
        }

        /* Responsive Design */
        @media (max-width: 1200px) {
            .dashboard-grid {
                grid-template-columns: repeat(4, 1fr);
            }

            .stats-grid {
                grid-template-columns: repeat(2, 1fr);
            }
        }

        @media (max-width: 992px) {
            .dashboard-grid {
                grid-template-columns: repeat(3, 1fr);
            }

            .stats-grid {
                grid-template-columns: repeat(2, 1fr);
            }
        }

        @media (max-width: 768px) {
            .navbar {
                padding: 12px 16px;
                min-height: 56px;
            }

            .navbar-brand {
                font-size: 16px;
            }

            .navbar-right {
                gap: 12px;
            }

            .user-badge {
                display: none;
            }

            .container {
                padding: 20px 16px;
            }

            .dashboard-header h1 {
                font-size: 22px;
            }

            .dashboard-grid {
                grid-template-columns: repeat(2, 1fr);
                gap: 10px;
            }

            .stats-grid {
                grid-template-columns: repeat(2, 1fr);
            }

            .module-card {
                padding: 16px 12px;
                min-height: 120px;
                font-size: 12px;
            }

            .module-icon {
                font-size: 28px;
            }
        }

        @media (max-width: 480px) {
            .dashboard-grid {
                grid-template-columns: 1fr;
                gap: 8px;
            }

            .module-card {
                clip-path: none;
                border-radius: 8px;
                padding: 14px;
                min-height: 110px;
            }

            .stats-grid {
                grid-template-columns: 1fr;
            }

            .navbar-right {
                gap: 8px;
                font-size: 12px;
            }
        }
    </style>
</head>
<body>
    <!-- Top Navigation Bar -->
    <nav class="navbar">
        <div class="navbar-brand"><i class="fas fa-hospital-alt"></i> Clinic & Medical Services</div>
        <div class="navbar-right">
            <a href="dashboard.php" class="dashboard-link" title="Dashboard"><i class="fas fa-home"></i> Dashboard</a>
            <a href="#" class="help-link" title="Help & Support"><i class="fas fa-question-circle"></i> Help</a>
            <div class="user-info">
                <button class="user-dropdown-btn" onclick="toggleUserDropdown(event)">
                    <span><?php echo htmlspecialchars($userName); ?></span>
                    <span class="user-badge"><?php echo htmlspecialchars($userRole); ?></span>
                    <i class="fas fa-chevron-down chevron"></i>
                </button>
                <div class="user-dropdown-menu" id="userDropdown">
                    <a href="auth/logout.php"><i class="fas fa-sign-out-alt"></i> Logout</a>
                </div>
            </div>
        </div>
    </nav>
    
    <!-- Main Content -->
    <div class="container">
        <!-- Message Alert -->
        <?php if ($message): ?>
            <div class="alert alert-<?php echo htmlspecialchars($message['type']); ?>">
                <?php echo htmlspecialchars($message['text']); ?>
            </div>
        <?php endif; ?>
        
        <!-- Dashboard Header -->
        <div class="dashboard-header">
            <h1><?php echo $greeting; ?>, <?php echo htmlspecialchars($_SESSION['full_name'] ?? $_SESSION['username'] ?? 'User'); ?>! <i class="fas fa-hand"></i></h1>
            <p>Clinic & Medical Services Management System</p>
        </div>

        <!-- Three-Column Layout -->
        <div class="dashboard-wrapper">
            <!-- Main Content: Modules Section (Now on Top) -->
            <div>
                <!-- All Modules Section -->
                <div class="modules-section">
                    <h2><i class="fas fa-th"></i> Clinic Management Modules</h2>
                    <div class="dashboard-grid">
                        <!-- Medical Records Module -->
                        <a href="modules/medical_records/index.php" class="module-card first-card">
                            <span class="module-icon"><i class="fas fa-clipboard-list"></i></span>
                            <div class="module-title">Medical Records</div>
                        </a>
                        <!-- Consultations Module -->
                        <a href="modules/consultations/index.php" class="module-card">
                            <span class="module-icon"><i class="fas fa-stethoscope"></i></span>
                            <div class="module-title">Consultations</div>
                        </a>
                        <!-- Medicines Module -->
                        <a href="modules/medicines/index.php" class="module-card">
                            <span class="module-icon"><i class="fas fa-prescription-bottle-alt"></i></span>
                            <div class="module-title">Medicines</div>
                        </a>
                        <!-- Medical Clearance Module -->
                        <a href="modules/medical_clearance/index.php" class="module-card">
                            <span class="module-icon"><i class="fas fa-certificate"></i></span>
                            <div class="module-title">Medical Clearance</div>
                        </a>
                        <!-- Incident Reports Module -->
                        <a href="modules/incident_reports/index.php" class="module-card last-card">
                            <span class="module-icon"><i class="fas fa-exclamation-triangle"></i></span>
                            <div class="module-title">Incident Reports</div>
                        </a>
                        <!-- Audit Logs Module (Admin Only) -->
                        <?php if (hasRole(ROLE_ADMIN)): ?>
                        <a href="modules/audit_logs/index.php" class="module-card last-card">
                            <span class="module-icon"><i class="fas fa-file-alt"></i></span>
                            <div class="module-title">Audit Logs</div>
                            <span class="access-badge">Admin Only</span>
                        </a>
                        <?php endif; ?>
                    </div>
                </div>
            </div>

            <!-- Sidebar: Quick Stats (Now Below Modules) -->
            <div class="sidebar-section">
                <h3><i class="fas fa-chart-bar"></i> Quick Stats</h3>
                <div class="sidebar-section-content">
                    <div class="stats-grid">
                        <div class="stat-card">
                            <div class="stat-label">Total Incidents</div>
                            <div class="stat-number"><?php echo $stats['total_incidents']; ?></div>
                        </div>
                        <div class="stat-card">
                            <div class="stat-label">Today</div>
                            <div class="stat-number"><?php echo $stats['incidents_today']; ?></div>
                        </div>
                        <div class="stat-card">
                            <div class="stat-label">Clearances</div>
                            <div class="stat-number"><?php echo $stats['clearances_issued']; ?></div>
                        </div>
                        <div class="stat-card">
                            <div class="stat-label">Records</div>
                            <div class="stat-number"><?php echo $stats['medical_records']; ?></div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Recent Incident Reports Section -->
            <div class="card">
                <div class="card-header">
                    <h3>
                        <i class="fas fa-bell"></i> Recent Incident Reports
                    </h3>
                </div>
                <?php if (count($recent_incidents) > 0): ?>
                <div class="card-body">
                    <div style="display: grid; gap: 12px;">
                        <?php foreach ($recent_incidents as $incident): ?>
                        <div style="background: #f9fafb; padding: 12px; border-radius: 6px; border-left: 4px solid #16a34a; display: flex; justify-content: space-between; align-items: center; gap: 12px;">
                            <div>
                                <div style="font-weight: 600; color: #1f2937; margin-bottom: 4px; font-size: 13px;">
                                    <?php echo htmlspecialchars($incident['student_name'] ?? 'Unknown'); ?>
                                </div>
                                <div style="font-size: 12px; color: #6b7280; margin-bottom: 2px;">
                                    <?php echo htmlspecialchars($incident['nature_of_injury'] ?? 'No description'); ?>
                                </div>
                                <div style="font-size: 11px; color: #9ca3af;">
                                    <?php 
                                    $date = $incident['created_at'] ? date('M d, Y at g:i A', strtotime($incident['created_at'])) : 'N/A';
                                    echo $date;
                                    ?>
                                </div>
                            </div>
                            <a href="modules/incident_reports/index.php" class="btn-sm" style="white-space: nowrap;">
                                <i class="fas fa-eye"></i> View
                            </a>
                        </div>
                        <?php endforeach; ?>
                    </div>
                </div>
                <?php else: ?>
                <div class="card-body" style="text-align: center; color: #9ca3af; padding: 20px;">
                    <i class="fas fa-inbox" style="font-size: 28px; margin-bottom: 8px; display: block; color: #d1d5db;"></i>
                    <div style="font-size: 13px;">No incident reports yet</div>
                </div>
                <?php endif; ?>
            </div>
        </div>
    </div>
    <script src="assets/js/main.js"></script>
    <script src="assets/js/form-validator.js"></script>
    <script src="assets/js/table-manager.js"></script>
    <script>
        // User dropdown toggle
        function toggleUserDropdown(event) {
            event.preventDefault();
            const button = event.target.closest('.user-dropdown-btn');
            const menu = document.getElementById('userDropdown');
            
            if (!button) return;
            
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
            const menu = document.getElementById('userDropdown');
            const button = document.querySelector('.user-dropdown-btn');
            
            if (userInfo && !userInfo.contains(event.target)) {
                if (menu) menu.classList.remove('open');
                if (button) button.classList.remove('open');
            }
        });
    </script>
</body>
</html>

