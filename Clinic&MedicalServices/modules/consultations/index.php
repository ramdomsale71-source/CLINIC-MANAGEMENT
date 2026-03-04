<?php
/**
 * Module 2: Consultation & Treatment Logs
 * List all consultations with search and filtering
 */

session_start();
require_once '../../config/database.php';
require_once '../../config/constants.php';
require_once '../../includes/functions.php';

// Check authentication
checkRoleAccess([ROLE_NURSE, ROLE_DOCTOR]);

// Get user info
$userName = $_SESSION['full_name'] ?? $_SESSION['username'] ?? 'User';
$userRole = $_SESSION['role'] ?? 'Guest';

// Get current page
$page = isset($_GET['page']) ? (int)$_GET['page'] : 1;
$search = isset($_GET['search']) ? sanitize($_GET['search']) : '';
$itemsPerPage = 10;

// Build query
$query = 'SELECT c.*, m.full_name as student_name FROM consultations c 
          LEFT JOIN medical_records m ON c.student_id = m.student_id WHERE 1=1';
$params = [];

if (!empty($search)) {
    $query .= ' AND (c.student_id LIKE ? OR m.full_name LIKE ?)';
    $params[] = "%{$search}%";
    $params[] = "%{$search}%";
}

// Count total records
$countStmt = $pdo->prepare(str_replace('SELECT c.*, m.full_name as student_name', 'SELECT COUNT(*) as total', $query));
$countStmt->execute($params);
$totalRecords = $countStmt->fetch()['total'];

// Get pagination data
$pagination = getPaginationData($totalRecords, $itemsPerPage, $page);

// Get records with pagination
$query .= ' ORDER BY c.visit_date DESC LIMIT ? OFFSET ?';
$params[] = $itemsPerPage;
$params[] = $pagination['offset'];

$stmt = $pdo->prepare($query);
$stmt->execute($params);
$records = $stmt->fetchAll();

$message = getFlashMessage();
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Consultations - Clinic System</title>
    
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
        
        .search-section {
            background: white;
            padding: 20px;
            border-radius: 8px;
            margin-bottom: 20px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.08);
        }
        
        .search-grid {
            display: flex;
            gap: 15px;
            margin-bottom: 15px;
        }
        
        .form-group {
            flex: 1;
            display: flex;
            flex-direction: column;
        }
        
        .form-group input {
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 5px;
            font-size: 14px;
        }
        
        .search-btn {
            padding: 10px 20px;
            background: #2E6F40;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-weight: 600;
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
        
        .action-buttons {
            display: flex;
            gap: 10px;
        }
        
        .btn-view,
        .btn-edit {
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
        
        .btn-edit {
            background: #ffc107;
            color: #333;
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
        
        .no-records {
            text-align: center;
            padding: 40px;
            color: #999;
        }

        /* Modal Styles */
        .modal {
            display: none;
            position: fixed;
            z-index: 1000;
            left: 0;
            top: 0;
            width: 100%;
            height: 100%;
            background-color: rgba(0, 0, 0, 0.5);
            animation: fadeIn 0.3s ease;
        }

        .modal.show {
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .modal-content {
            background: white;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 5px 30px rgba(0, 0, 0, 0.3);
            max-width: 600px;
            width: 90%;
            max-height: 90vh;
            overflow-y: auto;
            animation: slideIn 0.3s ease;
        }

        .modal-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
            border-bottom: 2px solid #2E6F40;
            padding-bottom: 15px;
        }

        .modal-title {
            font-size: 20px;
            font-weight: 700;
        }

        .modal-close {
            background: none;
            border: none;
            font-size: 24px;
            cursor: pointer;
            color: #666;
        }

        .modal-close:hover {
            color: #333;
        }

        .form-group {
            margin-bottom: 15px;
        }

        .form-group label {
            display: block;
            margin-bottom: 8px;
            font-weight: 600;
        }

        .form-group input,
        .form-group textarea {
            width: 100%;
            padding: 12px;
            border: 1px solid #ddd;
            border-radius: 5px;
            font-size: 14px;
            font-family: inherit;
            box-sizing: border-box;
        }

        .form-group textarea {
            resize: vertical;
            min-height: 80px;
        }

        .form-actions {
            display: flex;
            gap: 10px;
            justify-content: flex-end;
            margin-top: 20px;
        }

        .btn-submit, .btn-cancel {
            padding: 10px 20px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-weight: 600;
        }

        .btn-submit {
            background: #2E6F40;
            color: white;
        }

        .btn-cancel {
            background: #eee;
            color: #333;
        }

        @keyframes fadeIn {
            from { opacity: 0; }
            to { opacity: 1; }
        }

        @keyframes slideIn {
            from { transform: translateY(-50px); opacity: 0; }
            to { transform: translateY(0); opacity: 1; }
        }
    </style>
</head>
<body>
    <!-- Sidebar Navigation -->
    
    <!-- Navigation -->
    <nav class="navbar">
        <div class="navbar-brand"><i class="fas fa-stethoscope"></i> Consultation & Treatment Logs</div>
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
    
    <!-- Main Content -->
    <div class="container">
        <?php if ($message): ?>
            <div class="message-alert <?php echo htmlspecialchars($message['type']); ?>">
                <?php echo htmlspecialchars($message['text']); ?>
            </div>
        <?php endif; ?>
        
        <!-- Page Header -->
        <div class="page-header">
            <h1 class="page-title"><i class="fas fa-stethoscope"></i> Consultation & Treatment Logs</h1>
            <?php if (hasRole(ROLE_NURSE)): ?>
                <button type="button" onclick="openAddConsultationModal()" class="add-btn">+ Log Consultation</button>
            <?php endif; ?>
        </div>
        
        <!-- Search Section -->
        <div class="search-section">
            <form method="GET" class="search-form">
                <div class="search-grid">
                    <div class="form-group">
                        <input type="text" name="search" placeholder="Search by Student ID or Name" 
                               value="<?php echo htmlspecialchars($search); ?>">
                    </div>
                    <button type="submit" class="search-btn"><i class="fas fa-search"></i> Search</button>
                    <a href="index.php" style="padding: 10px 20px; background: #eee; border-radius: 5px; color: #333; text-decoration: none; font-weight: 600;">Reset</a>
                </div>
            </form>
        </div>
        
        <!-- Records Table -->
        <div class="records-table-container">
            <?php if (count($records) > 0): ?>
                <table>
                    <thead>
                        <tr>
                            <th>Visit Date</th>
                            <th>Student ID</th>
                            <th>Student Name</th>
                            <th>Reason for Visit</th>
                            <th>Diagnosis</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <?php foreach ($records as $record): ?>
                            <tr>
                                <td><?php echo formatDateTime($record['visit_date']); ?></td>
                                <td><strong><?php echo htmlspecialchars($record['student_id']); ?></strong></td>
                                <td><?php echo htmlspecialchars($record['student_name'] ?? 'Unknown'); ?></td>
                                <td><?php echo htmlspecialchars(substr($record['reason'], 0, 50)) . (strlen($record['reason']) > 50 ? '...' : ''); ?></td>
                                <td><?php echo $record['diagnosis'] ? htmlspecialchars(substr($record['diagnosis'], 0, 50)) . '...' : '<em style="color: #999;">Pending</em>'; ?></td>
                                <td>
                                    <div class="action-buttons">
                                        <a href="view.php?id=<?php echo $record['id']; ?>" class="btn-view">View</a>
                                        <?php if (hasRole(ROLE_NURSE)): ?>
                                            <button class="btn-edit" onclick="openEditModal(<?php echo htmlspecialchars(json_encode($record)); ?>)">Edit</button>
                                        <?php endif; ?>
                                    </div>
                                </td>
                            </tr>
                        <?php endforeach; ?>
                    </tbody>
                </table>
                <div class="pagination">
                    <?php for ($i = 1; $i <= $pagination['total_pages']; $i++): ?>
                        <?php if ($i === $page): ?>
                            <span class="active"><?php echo $i; ?></span>
                        <?php else: ?>
                            <a href="?page=<?php echo $i; ?>&search=<?php echo urlencode($search); ?>"><?php echo $i; ?></a>
                        <?php endif; ?>
                    <?php endfor; ?>
                </div>
            <?php else: ?>
                <div class="no-records">
                    <p>No consultations found. <?php if (hasRole(ROLE_NURSE)): ?><button type="button" onclick="openAddConsultationModal()" style="background: none; border: none; color: #2E6F40; cursor: pointer; text-decoration: underline; font-weight: 600;">Log new consultation</button><?php endif; ?></p>
                </div>
            <?php endif; ?>
        </div>
    </div>

    <!-- Add Consultation Modal -->
    <div id="addConsultationModal" class="smooth-modal">
        <div class="smooth-modal-content">
            <button class="modal-close-x" onclick="closeAddConsultationModal()"><i class="fas fa-times"></i></button>
            <iframe id="addConsultationIframe" class="modal-iframe" frameborder="0"></iframe>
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

    <!-- Edit Modal -->
    <div id="editModal" class="modal" onclick="if(event.target === this) closeEditModal()">
        <div class="modal-content">
            <div class="modal-header">
                <h2 class="modal-title"><i class="fas fa-pencil-alt"></i> Edit Consultation</h2>
                <button class="modal-close" onclick="closeEditModal()">×</button>
            </div>
            
            <form method="POST" id="editModalForm" action="">
                <input type="hidden" name="action" value="update">
                <input type="hidden" id="modal_id" name="id">
                
                <div class="form-group">
                    <label>Student</label>
                    <div style="padding: 12px; background: #f5f5f5; border-radius: 5px;">
                        <span id="modal_student_name"></span> (ID: <span id="modal_student_id"></span>)
                    </div>
                </div>
                
                <div class="form-group">
                    <label for="modal_reason">Reason for Visit *</label>
                    <textarea id="modal_reason" name="reason" required rows="3"></textarea>
                </div>

                <div style="background: #f0f4ff; padding: 20px; border-radius: 8px; margin-bottom: 20px;">
                    <h3 style="font-size: 14px; margin-bottom: 15px; color: #2E6F40; font-weight: 600;">Vital Signs</h3>
                    <div style="display: grid; grid-template-columns: repeat(2, 1fr); gap: 20px;">
                        <div class="form-group">
                            <label for="modal_bp_systolic">BP Systolic (mmHg)</label>
                            <input type="number" id="modal_bp_systolic" name="bp_systolic" min="0" max="300">
                        </div>
                        <div class="form-group">
                            <label for="modal_bp_diastolic">BP Diastolic (mmHg)</label>
                            <input type="number" id="modal_bp_diastolic" name="bp_diastolic" min="0" max="200">
                        </div>
                    </div>
                    <div style="display: grid; grid-template-columns: repeat(2, 1fr); gap: 20px; margin-top: 15px;">
                        <div class="form-group">
                            <label for="modal_temperature">Temperature (°C)</label>
                            <input type="number" id="modal_temperature" name="temperature" step="0.1" min="35" max="42">
                        </div>
                        <div class="form-group">
                            <label for="modal_pulse">Pulse (bpm)</label>
                            <input type="number" id="modal_pulse" name="pulse" min="0" max="200">
                        </div>
                    </div>
                </div>
                
                <div class="form-group">
                    <label for="modal_treatment">Treatment</label>
                    <textarea id="modal_treatment" name="treatment" rows="3"></textarea>
                </div>
                
                <div class="form-group">
                    <label for="modal_notes">Notes</label>
                    <textarea id="modal_notes" name="notes" rows="3"></textarea>
                </div>
                
                <div class="form-actions">
                    <button type="button" onclick="closeEditModal()" class="btn-cancel">Cancel</button>
                    <button type="submit" class="btn-submit"><i class="fas fa-save"></i> Save Changes</button>
                </div>
            </form>
        </div>
    </div>

    <script>
        function openEditModal(record) {
            document.getElementById('modal_id').value = record.id;
            document.getElementById('modal_student_name').textContent = record.student_name || 'Unknown';
            document.getElementById('modal_student_id').textContent = record.student_id;
            document.getElementById('modal_reason').value = record.reason || '';
            document.getElementById('modal_bp_systolic').value = record.bp_systolic || '';
            document.getElementById('modal_bp_diastolic').value = record.bp_diastolic || '';
            document.getElementById('modal_temperature').value = record.temperature || '';
            document.getElementById('modal_pulse').value = record.pulse || '';
            document.getElementById('modal_treatment').value = record.treatment || '';
            document.getElementById('modal_notes').value = record.notes || '';
            
            // Update form action to submit to view page
            document.getElementById('editModalForm').action = 'view.php?id=' + record.id;
            
            document.getElementById('editModal').classList.add('show');
        }

        function closeEditModal() {
            document.getElementById('editModal').classList.remove('show');
        }

        // Close modal when pressing Escape
        document.addEventListener('keydown', function(event) {
            if (event.key === 'Escape') {
                closeEditModal();
            }
        });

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

        // Smooth Modal Popup for Add Consultation
        function openAddConsultationModal() {
            const modal = document.getElementById('addConsultationModal');
            const iframe = document.getElementById('addConsultationIframe');
            
            // Set iframe source to add.php
            iframe.src = 'add.php?iframe=1';
            
            // Show modal with animation
            modal.style.display = 'flex';
            setTimeout(() => modal.classList.add('active'), 10);
        }

        function closeAddConsultationModal() {
            const modal = document.getElementById('addConsultationModal');
            modal.classList.remove('active');
            setTimeout(() => {
                modal.style.display = 'none';
                document.getElementById('addConsultationIframe').src = '';
            }, 300);
        }

        // Close modal when clicking outside
        document.getElementById('addConsultationModal').addEventListener('click', function(e) {
            if (e.target === this) {
                closeAddConsultationModal();
            }
        });
    </script>
</body>
</html>

