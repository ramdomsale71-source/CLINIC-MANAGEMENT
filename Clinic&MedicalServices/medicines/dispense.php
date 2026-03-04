<?php
/**
 * Module 3: Dispense Medicine
 * Nurse dispenses medicine and deducts from inventory
 */

session_start();
require_once '../../config/database.php';
require_once '../../config/constants.php';
require_once '../../includes/functions.php';

checkRoleAccess(ROLE_NURSE);

$medicineId = isset($_GET['id']) ? (int)$_GET['id'] : 0;

// Fetch medicine
try {
    $stmt = $pdo->prepare('SELECT * FROM medicines WHERE id = ? AND status = ?');
    $stmt->execute([$medicineId, 'Active']);
    $medicine = $stmt->fetch();
    
    if (!$medicine) {
        die('Medicine not found');
    }
} catch (PDOException $e) {
    die('Database error');
}

// Get students from medical_records
$studentStmt = $pdo->prepare('SELECT student_id, full_name FROM medical_records ORDER BY full_name');
$studentStmt->execute();
$students = $studentStmt->fetchAll();

$error = '';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $medicineId = isset($_POST['medicine_id']) ? (int)$_POST['medicine_id'] : 0;
    $studentId = sanitize($_POST['student_id'] ?? '');
    $quantity = isset($_POST['quantity']) ? (int)$_POST['quantity'] : 0;
    $reason = sanitize($_POST['reason'] ?? '');
    $consultationId = isset($_POST['consultation_id']) ? (int)$_POST['consultation_id'] : null;
    
    if (empty($studentId) || $quantity <= 0) {
        $error = 'Student and quantity are required';
    } elseif ($quantity > $medicine['quantity']) {
        $error = 'Insufficient stock available';
    } else {
        try {
            $pdo->beginTransaction();
            
            // Deduct from inventory
            $updateStmt = $pdo->prepare('UPDATE medicines SET quantity = quantity - ? WHERE id = ?');
            $updateStmt->execute([$quantity, $medicineId]);
            
            // Get student full name
            $studentStmt = $pdo->prepare('SELECT full_name FROM medical_records WHERE student_id = ?');
            $studentStmt->execute([$studentId]);
            $studentRecord = $studentStmt->fetch();
            $studentName = $studentRecord['full_name'] ?? 'Unknown';
            
            // Log dispensing
            $logStmt = $pdo->prepare("
                INSERT INTO medicine_dispensing_log 
                (medicine_id, student_id, consultation_id, quantity_dispensed, reason, dispensed_by, dispensed_at)
                VALUES (?, ?, ?, ?, ?, ?, NOW())
            ");
            
            if (!$logStmt->execute([$medicineId, $studentId, $consultationId, $quantity, $reason, $_SESSION['user_id']])) {
                throw new Exception('Failed to insert dispensing log: ' . implode(', ', $logStmt->errorInfo()));
            }
            
            $pdo->commit();
            
            logActivity($_SESSION['user_id'], 'DISPENSE_MEDICINE', "Dispensed {$quantity} of {$medicine['medicine_name']} to {$studentName}", $pdo);
            redirectWithMessage('index.php', "✓ Dispensed to {$studentName}", 'success');
        } catch (Exception $e) {
            $pdo->rollBack();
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
    <title>Dispense Medicine - Clinic System</title>
    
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
            max-width: 700px;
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
        .medicine-info {
            background: #e8f4f8;
            padding: 15px;
            border-radius: 5px;
            margin-bottom: 30px;
            border-left: 4px solid #2E6F40;
        }
        .medicine-item {
            display: flex;
            justify-content: space-between;
            margin-bottom: 10px;
        }
        .medicine-label {
            font-weight: 600;
        }
        .form-group {
            display: flex;
            flex-direction: column;
            margin-bottom: 20px;
        }
        .form-group label {
            margin-bottom: 8px;
            font-weight: 600;
        }
        .form-group input,
        .form-group select,
        .form-group textarea {
            padding: 12px;
            border: 1px solid #ddd;
            border-radius: 5px;
            font-size: 14px;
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
            background: #28a745;
            color: white;
        }
        .btn-cancel {
            background: #eee;
            color: #333;
        }
    </style>
</head>
<body>
    <nav class="navbar">
        <div><i class="fas fa-hospital-alt"></i> Dispense Medicine</div>
        <div style="display: flex; gap: 15px;">
        </div>
    </nav>
    
    <div style="padding: 15px 30px; border-bottom: 1px solid #e0e0e0; background: #f9fafb;">
        <a href="../../dashboard.php" style="color: #2E6F40; text-decoration: none; font-weight: 600;">← Back to Main Dashboard</a>
    </div>
    
    <div class="container">
        <div class="form-container">
            <div class="form-title"><i class="fas fa-prescription-bottle-alt"></i> Dispense Medicine</div>
            
            <!-- Medicine Info -->
            <div class="medicine-info">
                <div class="medicine-item">
                    <span class="medicine-label">Medicine:</span>
                    <strong><?php echo htmlspecialchars($medicine['medicine_name']); ?></strong>
                </div>
                <div class="medicine-item">
                    <span class="medicine-label">Current Stock:</span>
                    <strong><?php echo $medicine['quantity']; ?> <?php echo htmlspecialchars($medicine['unit'] ?? 'units'); ?></strong>
                </div>
            </div>
            
            <?php if ($error): ?>
                <div class="message-alert"><?php echo htmlspecialchars($error); ?></div>
            <?php endif; ?>
            
            <form method="POST" action="<?php echo htmlspecialchars($_SERVER['PHP_SELF']); ?>">
                <input type="hidden" name="medicine_id" value="<?php echo $medicineId; ?>">
                <div class="form-group">
                    <label for="student_id">Select Student *</label>
                    <select id="student_id" name="student_id" required>
                        <option value="">-- Select Student --</option>
                        <?php foreach ($students as $student): ?>
                            <option value="<?php echo htmlspecialchars($student['student_id']); ?>">
                                <?php echo htmlspecialchars($student['student_id'] . ' - ' . $student['full_name']); ?>
                            </option>
                        <?php endforeach; ?>
                    </select>
                </div>
                
                <div class="form-group">
                    <label for="quantity">Quantity to Dispense *</label>
                    <input type="number" id="quantity" name="quantity" required min="1" 
                           max="<?php echo $medicine['quantity']; ?>" placeholder="Enter quantity">
                </div>
                
                <div class="form-group">
                    <label for="reason">Reason for Dispensing</label>
                    <textarea id="reason" name="reason" placeholder="e.g., Patient consultation, First aid..."></textarea>
                </div>
                
                <div class="form-group">
                    <label for="consultation_id">Related Consultation (Optional)</label>
                    <input type="number" id="consultation_id" name="consultation_id" placeholder="Consultation ID">
                </div>
                
                <div class="form-actions">
                    <a href="index.php" class="btn-cancel">Cancel</a>
                    <button type="submit" class="btn-submit"><i class="fas fa-check-circle"></i> Dispense</button>
                </div>
            </form>
        </div>
    </div>
</body>
</html>

