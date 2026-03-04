<?php
/**
 * Sidebar Navigation Component
 * Include this in all pages for consistent navigation
 */

// Determine base URL path
$base_url = '/Clinic&MedicalServices';
?>

<!-- Mobile Hamburger Button -->
<button class="mobile-hamburger" onclick="toggleSidebar()" title="Menu"><i class="fas fa-bars"></i></button>

<!-- Sidebar Overlay (closes sidebar on click) -->
<div class="sidebar-overlay" onclick="closeSidebar()"></div>

<aside class="sidebar">
    <div class="sidebar-header">
        <h2><i class="fas fa-hospital-alt"></i> Clinic System</h2>
    </div>
    
    <nav class="sidebar-nav">
        <!-- Dashboard -->
        <a href="<?php echo $base_url; ?>/dashboard.php" class="nav-item <?php echo strpos($_SERVER['REQUEST_URI'], 'dashboard.php') !== false ? 'active' : ''; ?>">
            <span class="nav-icon"><i class="fas fa-chart-line"></i></span>
            <span class="nav-text">Dashboard</span>
        </a>
        
        <!-- Module 1: Medical Records -->
        <a href="<?php echo $base_url; ?>/modules/medical_records/index.php" class="nav-item <?php echo strpos($_SERVER['REQUEST_URI'], 'medical_records') !== false ? 'active' : ''; ?>">
            <span class="nav-icon"><i class="fas fa-clipboard-list"></i></span>
            <span class="nav-text">Medical Records</span>
        </a>
        
        <!-- Module 2: Consultations -->
        <a href="<?php echo $base_url; ?>/modules/consultations/index.php" class="nav-item <?php echo strpos($_SERVER['REQUEST_URI'], 'consultations') !== false ? 'active' : ''; ?>">
            <span class="nav-icon"><i class="fas fa-stethoscope"></i></span>
            <span class="nav-text">Consultations</span>
        </a>
        
        <!-- Module 3: Medicines -->
        <a href="<?php echo $base_url; ?>/modules/medicines/index.php" class="nav-item <?php echo strpos($_SERVER['REQUEST_URI'], 'medicines') !== false ? 'active' : ''; ?>">
            <span class="nav-icon"><i class="fas fa-prescription-bottle-alt"></i></span>
            <span class="nav-text">Medicines</span>
        </a>
        
        <!-- Module 4: Medical Clearance -->
        <a href="<?php echo $base_url; ?>/modules/medical_clearance/index.php" class="nav-item <?php echo strpos($_SERVER['REQUEST_URI'], 'medical_clearance') !== false ? 'active' : ''; ?>">
            <span class="nav-icon"><i class="fas fa-certificate"></i></span>
            <span class="nav-text">Medical Clearance</span>
        </a>
        
        <!-- Module 5: Incidents -->
        <a href="<?php echo $base_url; ?>/modules/incident_reports/index.php" class="nav-item <?php echo strpos($_SERVER['REQUEST_URI'], 'incident_reports') !== false ? 'active' : ''; ?>">
            <span class="nav-icon"><i class="fas fa-exclamation-triangle"></i></span>
            <span class="nav-text">Incidents</span>
        </a>
        
        <!-- Module 6: Audit Logs (Admin Only) -->
        <?php if (hasRole(ROLE_ADMIN)): ?>
            <hr class="sidebar-divider">
            <a href="<?php echo $base_url; ?>/modules/audit_logs/index.php" class="nav-item <?php echo strpos($_SERVER['REQUEST_URI'], 'audit_logs') !== false ? 'active' : ''; ?>">
                <span class="nav-icon"><i class="fas fa-file-alt"></i></span>
                <span class="nav-text">Audit Logs</span>
            </a>
        <?php endif; ?>
    </nav>
    
    <div class="sidebar-footer">
        <div class="user-info">
            <div class="user-name"><?php echo htmlspecialchars($_SESSION['full_name'] ?? 'User'); ?></div>
            <div class="user-role"><?php echo htmlspecialchars($_SESSION['role'] ?? ''); ?></div>
        </div>
    </div>
</aside>

<style>
    .sidebar {
        width: 250px;
        background: linear-gradient(135deg, #2E6F40 0%, #253D2C 100%);
        color: white;
        position: fixed;
        left: -250px;
        top: 0;
        height: 100vh;
        overflow-y: auto;
        display: flex;
        flex-direction: column;;
        z-index: 100;
        transition: left 0.3s ease;
    }
    
    .sidebar.open {
        left: 0;
    }
    
    .sidebar-header {
        padding: 80px 20px 20px 20px;
        border-bottom: 2px solid rgba(255, 255, 255, 0.2);
        display: flex;
        align-items: center;
        background: rgba(0, 0, 0, 0.1);
    }
    
    .sidebar-header h2 {
        font-size: 18px;
        font-weight: 700;
        margin: 0;
    }
    
    .sidebar-toggle {
        display: none;
    }
    
    .sidebar-nav {
        flex: 1;
        padding: 80px 0 20px 0;
        overflow-y: auto;
    }
    
    .nav-item {
        display: flex;
        align-items: center;
        padding: 15px 20px;
        color: rgba(255, 255, 255, 0.8);
        text-decoration: none;
        transition: all 0.3s ease;
        border-left: 4px solid transparent;
    }
    
    .nav-item:hover {
        background: rgba(255, 255, 255, 0.1);
        color: white;
        border-left-color: white;
    }
    
    .nav-item.active {
        background: rgba(255, 255, 255, 0.2);
        color: white;
        border-left-color: #ffc107;
        font-weight: 600;
    }
    
    .nav-icon {
        font-size: 20px;
        margin-right: 12px;
        width: 24px;
        text-align: center;
    }
    
    .nav-text {
        font-size: 14px;
    }
    
    .sidebar-divider {
        margin: 15px 0;
        border: none;
        border-top: 1px solid rgba(255, 255, 255, 0.2);
    }
    
    .sidebar-footer {
        padding: 20px;
        border-top: 2px solid rgba(255, 255, 255, 0.2);
        background: rgba(0, 0, 0, 0.1);
    }
    
    .user-info {
        margin-bottom: 15px;
    }
    
    .user-name {
        font-weight: 600;
        font-size: 14px;
        margin-bottom: 4px;
    }
    
    .user-role {
        font-size: 12px;
        opacity: 0.8;
    }
    
    .logout-btn {
        display: block;
        background: rgba(255, 255, 255, 0.2);
        color: white;
        padding: 10px 15px;
        border-radius: 0px;
        text-decoration: none;
        text-align: center;
        font-weight: 600;
        font-size: 13px;
        transition: all 0.3s ease;
        border: 1px solid rgba(255, 255, 255, 0.3);
    }
    
    .logout-btn:hover {
        background: rgba(255, 0, 0, 0.8);
        border-color: rgba(255, 0, 0, 0.8);
    }
    
    /* Adjust main content when sidebar is present */
    body.with-sidebar {
        margin-left: 0;
    }
    
    body.with-sidebar .navbar {
        margin-left: 0;
    }
    
    /* Mobile hamburger button */
    .mobile-hamburger {
        display: block;
        position: fixed;
        top: 0;
        left: 0;
        width: 50px;
        height: 70px;
        background: linear-gradient(135deg, #2E6F40 0%, #253D2C 100%);
        border: none;
        border-radius: 0px;
        color: white;
        font-size: 24px;
        cursor: pointer;
        z-index: 9999;
    }
    
    /* Sidebar overlay for mobile */
    .sidebar-overlay {
        display: none;
        position: fixed;
        top: 0;
        left: 0;
        right: 0;
        bottom: 0;
        background: rgba(0, 0, 0, 0.5);
        z-index: 50;
    }
    
    .sidebar-overlay.open {
        display: block;
    }
    
    /* Mobile sidebar toggle */
    @media (max-width: 768px) {
        body.with-sidebar {
            margin-left: 0;
        }
        
        body.with-sidebar.sidebar-open {
            margin-left: 0;
        }
    }
    
    /* Scrollbar styling */
    .sidebar::-webkit-scrollbar {
        width: 6px;
    }
    
    .sidebar::-webkit-scrollbar-track {
        background: rgba(255, 255, 255, 0.1);
    }
    
    .sidebar::-webkit-scrollbar-thumb {
        background: rgba(255, 255, 255, 0.3);
        border-radius: 0px;
    }
    
    .sidebar::-webkit-scrollbar-thumb:hover {
        background: rgba(255, 255, 255, 0.5);
    }
</style>

<script>
    function toggleSidebar() {
        const sidebar = document.querySelector('.sidebar');
        const overlay = document.querySelector('.sidebar-overlay');
        
        sidebar.classList.toggle('open');
        overlay.classList.toggle('open');
    }
    
    function closeSidebar() {
        const sidebar = document.querySelector('.sidebar');
        const overlay = document.querySelector('.sidebar-overlay');
        
        sidebar.classList.remove('open');
        overlay.classList.remove('open');
    }
    
    // Close sidebar when clicking on a nav item (mobile)
    document.querySelectorAll('.nav-item').forEach(item => {
        item.addEventListener('click', function() {
            if (window.innerWidth <= 768) {
                closeSidebar();
            }
        });
    });
</script>




