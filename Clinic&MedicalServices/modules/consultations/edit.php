<?php
/**
 * Consultation Edit Page
 */

session_start();
require_once '../../config/database.php';
require_once '../../config/constants.php';
require_once '../../includes/functions.php';

checkRoleAccess(ROLE_NURSE);

// Get user info
$userName = $_SESSION['full_name'] ?? $_SESSION['username'] ?? 'User';
$userRole = $_SESSION['role'] ?? 'Guest';

$id = isset($_GET['id']) ? (int)$_GET['id'] : 0;

try {
    $stmt = $pdo->prepare('
        SELECT c.*, m.full_name as student_name
        FROM consultations c
        LEFT JOIN medical_records m ON c.student_id = m.student_id
        WHERE c.id = ?
    ');
    $stmt->execute([$id]);
    $consultation = $stmt->fetch();
    
    if (!$consultation) {
        die('Consultation not found');
    }
} catch (PDOException $e) {
    die('Database error');
}

$error = '';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $reason = sanitize($_POST['reason'] ?? '');
    $treatment = sanitize($_POST['treatment'] ?? '');
    $notes = sanitize($_POST['notes'] ?? '');
    $bpSystolic = isset($_POST['bp_systolic']) ? (int)$_POST['bp_systolic'] : 0;
    $bpDiastolic = isset($_POST['bp_diastolic']) ? (int)$_POST['bp_diastolic'] : 0;
    $temperature = isset($_POST['temperature']) ? (float)$_POST['temperature'] : 0;
    $pulse = isset($_POST['pulse']) ? (int)$_POST['pulse'] : 0;
    
    if (!$reason) {
        $error = 'Reason is required';
    } else {
        try {
            $stmt = $pdo->prepare('
                UPDATE consultations 
                SET reason = ?, bp_systolic = ?, bp_diastolic = ?, temperature = ?, pulse = ?, 
                    treatment = ?, notes = ?, updated_at = NOW()
                WHERE id = ?
            ');
            $result = $stmt->execute([
                $reason, $bpSystolic, $bpDiastolic, $temperature, $pulse,
                $treatment, $notes, $id
            ]);
            
            if ($result) {
                logActivity($_SESSION['user_id'], 'UPDATE_CONSULTATION', 'Updated consultation for student ID: ' . $consultation['student_id'], $pdo);
                redirectWithMessage('view.php?id=' . $id, 'Consultation updated successfully', 'success');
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
    <title>Edit Consultation - Clinic System</title>
    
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
        .container { max-width: 800px; margin: 0 auto; padding: 30px 20px; }
        .form-container { background: white; padding: 30px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0, 0, 0, 0.08); }
        .form-title { font-size: 24px; font-weight: 700; margin-bottom: 30px; }
        .form-group { display: flex; flex-direction: column; margin-bottom: 20px; }
        .form-group label { margin-bottom: 8px; font-weight: 600; }
        .form-group input, .form-group textarea { padding: 12px; border: 1px solid #ddd; border-radius: 5px; font-size: 14px; font-family: inherit; }
        .form-row { display: grid; grid-template-columns: repeat(2, 1fr); gap: 20px; }
        .message-alert { background: #f8d7da; color: #721c24; padding: 15px; border-radius: 5px; margin-bottom: 20px; }
        .form-actions { display: flex; gap: 15px; justify-content: flex-end; margin-top: 30px; }
        .btn { padding: 12px 30px; border: none; border-radius: 5px; cursor: pointer; font-weight: 600; text-decoration: none; }
        .btn-submit { background: #2E6F40; color: white; }
        .btn-cancel { background: #eee; color: #333; }
    </style>
</head>
<body>
    <nav class="navbar">
        <div class="navbar-brand"><i class="fas fa-clipboard-list"></i> Edit Consultation</div>
        <div class="navbar-right">
            <a href="../../dashboard.php" class="dashboard-link" title="Dashboard"><i class="fas fa-home"></i> Dashboard</a>
            <a href="#" class="help-link" title="Help & Support"><i class="fas fa-question-circle"></i> Help</a>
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
        <div class="form-container">
            <div class="form-title"><i class="fas fa-pencil-alt"></i> Edit Consultation</div>
            
            <?php if ($error): ?>
                <div class="message-alert"><?php echo htmlspecialchars($error); ?></div>
            <?php endif; ?>
            
            <form method="POST">
                <div class="form-group">
                    <label>Student</label>
                    <div style="padding: 12px; background: #f5f5f5; border-radius: 5px;">
                        <?php echo htmlspecialchars($consultation['student_name']); ?> (ID: <?php echo htmlspecialchars($consultation['student_id']); ?>)
                    </div>
                </div>
                
                <div class="form-group">
                    <label for="reason">Reason for Visit *</label>
                    <textarea id="reason" name="reason" required rows="3"><?php echo htmlspecialchars($consultation['reason']); ?></textarea>
                </div>
                
                <div style="background: #f0f4ff; padding: 20px; border-radius: 8px; margin-bottom: 20px;">
                    <h3 style="font-size: 14px; margin-bottom: 15px; color: #2E6F40; font-weight: 600;">Vital Signs</h3>
                    
                    <div class="form-row">
                        <div class="form-group">
                            <label for="bp_systolic">BP Systolic (mmHg)</label>
                            <input type="number" id="bp_systolic" name="bp_systolic" value="<?php echo $consultation['bp_systolic']; ?>" min="0" max="300">
                        </div>
                        <div class="form-group">
                            <label for="bp_diastolic">BP Diastolic (mmHg)</label>
                            <input type="number" id="bp_diastolic" name="bp_diastolic" value="<?php echo $consultation['bp_diastolic']; ?>" min="0" max="200">
                        </div>
                    </div>
                    
                    <div class="form-row">
                        <div class="form-group">
                            <label for="temperature">Temperature (°C)</label>
                            <input type="number" id="temperature" name="temperature" value="<?php echo $consultation['temperature']; ?>" step="0.1" min="35" max="42">
                        </div>
                        <div class="form-group">
                            <label for="pulse">Pulse (bpm)</label>
                            <input type="number" id="pulse" name="pulse" value="<?php echo $consultation['pulse']; ?>" min="0" max="200">
                        </div>
                    </div>
                </div>
                
                <div class="form-group">
                    <label for="treatment">Treatment</label>
                    <textarea id="treatment" name="treatment" rows="3"><?php echo htmlspecialchars($consultation['treatment'] ?? ''); ?></textarea>
                </div>
                
                <div class="form-group">
                    <label for="notes">Notes</label>
                    <textarea id="notes" name="notes" rows="3"><?php echo htmlspecialchars($consultation['notes'] ?? ''); ?></textarea>
                </div>
                
                <div class="form-actions">
                    <a href="view.php?id=<?php echo $consultation['id']; ?>" class="btn btn-cancel">Cancel</a>
                    <button type="submit" class="btn btn-submit"><i class="fas fa-save"></i> Save Changes</button>
                </div>
            </form>
        </div>
    </div>
    
    <script>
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

