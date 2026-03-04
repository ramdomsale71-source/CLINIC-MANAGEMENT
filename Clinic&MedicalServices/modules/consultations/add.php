<?php
/**
 * Module 2: Add New Consultation
 * Only Nurse can log consultations, Doctor can add diagnosis later
 */

session_start();
require_once '../../config/database.php';
require_once '../../config/constants.php';
require_once '../../includes/functions.php';

checkRoleAccess(ROLE_NURSE);

$error = '';
$students = [];
$medicines = [];

// Get list of active students for dropdown
try {
    $stmt = $pdo->prepare('SELECT id, student_id, full_name FROM medical_records WHERE status = ? ORDER BY full_name');
    $stmt->execute(['Active']);
    $students = $stmt->fetchAll();
} catch (PDOException $e) {
    error_log($e->getMessage());
}

// Get list of medicines for dropdown
try {
    $stmt = $pdo->prepare('SELECT id, medicine_name FROM medicines WHERE status = ? ORDER BY medicine_name');
    $stmt->execute(['Active']);
    $medicines = $stmt->fetchAll();
} catch (PDOException $e) {
    error_log($e->getMessage());
}

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $studentId = sanitize($_POST['student_id'] ?? '');
    $visitDate = sanitize($_POST['visit_date'] ?? '');
    $visitTime = sanitize($_POST['visit_time'] ?? '');
    $chiefComplaint = sanitize($_POST['chief_complaint'] ?? '');
    $bpSystolic = isset($_POST['bp_systolic']) && $_POST['bp_systolic'] !== '' ? (int)$_POST['bp_systolic'] : null;
    $bpDiastolic = isset($_POST['bp_diastolic']) && $_POST['bp_diastolic'] !== '' ? (int)$_POST['bp_diastolic'] : null;
    $temperature = isset($_POST['temperature']) && $_POST['temperature'] !== '' ? (float)$_POST['temperature'] : null;
    $pulse = isset($_POST['pulse']) && $_POST['pulse'] !== '' ? (int)$_POST['pulse'] : null;
    $diagnosis = sanitize($_POST['diagnosis'] ?? '');
    $treatment = sanitize($_POST['treatment'] ?? '');
    $medicineId = sanitize($_POST['medicine_id'] ?? '');
    $medicineQuantity = isset($_POST['medicine_quantity']) && $_POST['medicine_quantity'] !== '' ? (int)$_POST['medicine_quantity'] : null;
    $medicineRemarks = sanitize($_POST['medicine_remarks'] ?? '');
    
    if (empty($studentId) || empty($visitDate) || empty($chiefComplaint)) {
        $error = 'Patient, Date/Time, and Chief Complaint are required';
    } else {
        try {
            $visitDateTime = $visitDate . ' ' . ($visitTime ?: '00:00:00');
            
            $stmt = $pdo->prepare("
                INSERT INTO consultations 
                (student_id, visit_date, reason, bp_systolic, bp_diastolic, temperature, pulse, diagnosis, treatment, created_by, created_at)
                VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, NOW())
            ");
            
            $result = $stmt->execute([
                $studentId, $visitDateTime, $chiefComplaint, $bpSystolic, $bpDiastolic, $temperature, $pulse, $diagnosis, $treatment, $_SESSION['user_id']
            ]);
            
            // Get the consultation ID immediately after INSERT, before any other queries
            $consultationId = $result ? $pdo->lastInsertId() : null;
            
            if ($result) {
                // Auto-dispense medicine if provided
                if (!empty($medicineId) && $medicineQuantity > 0) {
                    try {
                        // Get student name for dispensing record
                        $studentStmt = $pdo->prepare('SELECT full_name FROM medical_records WHERE student_id = ?');
                        $studentStmt->execute([$studentId]);
                        $student = $studentStmt->fetch();
                        $studentName = $student['full_name'] ?? 'Unknown';
                        
                        // Get medicine unit
                        $medStmt = $pdo->prepare('SELECT unit, quantity FROM medicines WHERE id = ?');
                        $medStmt->execute([$medicineId]);
                        $medicine = $medStmt->fetch();
                        
                        if ($medicine) {
                            // Check if enough stock
                            if ($medicine['quantity'] >= $medicineQuantity) {
                                // Create dispensing record
                                $dispensingStmt = $pdo->prepare("
                                    INSERT INTO medicine_dispensing_log 
                                    (medicine_id, student_id, consultation_id, quantity_dispensed, reason, dispensed_by, dispensed_at)
                                    VALUES (?, ?, ?, ?, ?, ?, NOW())
                                ");
                                
                                $reason = 'Prescribed during consultation - ' . ($medicineRemarks ?: 'No remarks');
                                $dispensingStmt->execute([
                                    $medicineId, $studentId, $consultationId, $medicineQuantity, $reason, $_SESSION['user_id']
                                ]);
                                
                                // Update medicine quantity
                                $updateStmt = $pdo->prepare('UPDATE medicines SET quantity = quantity - ? WHERE id = ?');
                                $updateStmt->execute([$medicineQuantity, $medicineId]);
                                
                                logActivity($_SESSION['user_id'], 'DISPENSE_MEDICINE', "Auto-dispensed $medicineQuantity of medicine ID: $medicineId during consultation", $pdo);
                            }
                        }
                    } catch (PDOException $e) {
                        error_log('Error dispensing medicine: ' . $e->getMessage());
                        // Continue anyway - consultation was saved successfully
                    }
                }
                
                logActivity($_SESSION['user_id'], 'CREATE_CONSULTATION', 'Logged consultation for student: ' . $studentId, $pdo);
                
                // If loaded in iframe, close modal and refresh parent page
                if (isset($_GET['iframe']) && $_GET['iframe'] === '1') {
                    echo "<script>
                        parent.closeAddConsultationModal();
                        parent.location.reload();
                    </script>";
                    exit;
                }
                
                redirectWithMessage('index.php', 'Consultation logged successfully', 'success');
            }
        } catch (PDOException $e) {
            $error = 'Database error: ' . $e->getMessage();
            error_log($e->getMessage());
        }
    }
}

$staffName = htmlspecialchars($_SESSION['full_name'] ?? $_SESSION['username'] ?? 'Staff');

// Check if loaded in iframe
$isIframe = isset($_GET['iframe']) && $_GET['iframe'] === '1';
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Log Consultation - Clinic System</title>
    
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
            font-family: 'Segoe UI', -apple-system, BlinkMacSystemFont, sans-serif;
            background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
            color: #2d3748;
            min-height: 100vh;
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
        
        .navbar-right {
            display: flex;
            gap: 15px;
            align-items: center;
        }
        
        .navbar-brand {
            font-size: 22px;
            font-weight: 700;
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
            transition: all 0.3s ease;
        }
        
        .logout-btn:hover {
            background: rgba(255, 255, 255, 0.3);
            transform: translateY(-2px);
        }
        
        .container {
            max-width: 1000px;
            margin: 0 auto;
            padding: 30px 20px;
        }
        
        .back-link {
            color: #16a34a;
            text-decoration: none;
            margin-bottom: 20px;
            display: inline-block;
            font-weight: 600;
            font-size: 14px;
            transition: all 0.3s ease;
        }
        
        .back-link:hover {
            color: #15803d;
            translate: -5px 0;
        }
        
        .page-title {
            font-size: 32px;
            font-weight: 800;
            margin: 20px 0 30px 0;
            color: #1a365d;
            text-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }
        
        .patient-info {
            background: white;
            padding: 25px;
            margin-bottom: 30px;
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
            border-left: 5px solid linear-gradient(135deg, #16a34a 0%, #15803d 100%);
            transition: all 0.3s ease;
        }
        
        .patient-info:hover {
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.15);
            transform: translateY(-2px);
        }
        
        .patient-info-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
            margin-bottom: 15px;
        }
        
        .patient-info-row:last-child {
            margin-bottom: 0;
        }
        
        .patient-info-row label {
            font-weight: 700;
            color: #16a34a;
            font-size: 13px;
            margin-bottom: 8px;
            display: block;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }
        
        .patient-info-row select,
        .patient-info-row input {
            padding: 12px 14px;
            border: 2px solid #e5e7eb;
            border-radius: 8px;
            font-size: 14px;
            width: 100%;
            background: white;
            transition: all 0.3s ease;
            font-weight: 500;
        }
        
        .patient-info-row select:focus,
        .patient-info-row input:focus {
            outline: none;
            border-color: #16a34a;
            box-shadow: 0 0 0 3px rgba(22, 163, 74, 0.1);
            background: #f0fdf4;
        }
        
        .section-box {
            background: white;
            border-radius: 12px;
            padding: 28px;
            margin-bottom: 25px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
            border-top: 4px solid #16a34a;
            transition: all 0.3s ease;
        }
        
        .section-box:hover {
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.12);
            transform: translateY(-2px);
        }
        
        .section-title {
            font-weight: 800;
            margin-bottom: 24px;
            font-size: 13px;
            color: #16a34a;
            text-transform: uppercase;
            letter-spacing: 1px;
            padding-bottom: 14px;
            border-bottom: 2px solid #f0fdf4;
            display: flex;
            align-items: center;
            gap: 10px;
        }
        
        .section-title i {
            font-size: 16px;
        }
        
        .form-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
            margin-bottom: 20px;
        }
        
        .form-row.full {
            grid-template-columns: 1fr;
        }
        
        .form-row.three-col {
            grid-template-columns: 1fr 1fr 1fr;
        }
        
        .form-group {
            display: flex;
            flex-direction: column;
        }
        
        .form-group label {
            font-weight: 700;
            margin-bottom: 8px;
            font-size: 13px;
            color: #374151;
            text-transform: uppercase;
            letter-spacing: 0.3px;
        }
        
        .form-group input,
        .form-group select,
        .form-group textarea {
            padding: 12px 14px;
            border: 2px solid #e5e7eb;
            border-radius: 8px;
            font-family: 'Segoe UI', sans-serif;
            font-size: 14px;
            transition: all 0.3s ease;
            background: white;
            font-weight: 500;
        }
        
        .form-group input::placeholder,
        .form-group textarea::placeholder {
            color: #9ca3af;
        }
        
        .form-group input:focus,
        .form-group select:focus,
        .form-group textarea:focus {
            outline: none;
            border-color: #16a34a;
            box-shadow: 0 0 0 3px rgba(22, 163, 74, 0.1);
            background: #f0fdf4;
        }
        
        .form-group textarea {
            resize: vertical;
            min-height: 100px;
            font-weight: 500;
        }
        
        .vital-signs {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 12px;
            background: linear-gradient(135deg, #f0fdf4 0%, #dcfce7 100%);
            padding: 15px;
            border-radius: 10px;
            margin-top: 15px;
            border: 2px solid #bbf7d0;
        }
        
        .vital-sign-group {
            display: flex;
            flex-direction: column;
        }
        
        .vital-sign-group label {
            font-weight: 700;
            margin-bottom: 8px;
            font-size: 12px;
            color: #15803d;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }
        
        .vital-sign-group input {
            padding: 10px;
            border: 2px solid #bbf7d0;
            border-radius: 6px;
            font-size: 14px;
            background: white;
            font-weight: 600;
            transition: all 0.3s ease;
        }
        
        .vital-sign-group input:focus {
            border-color: #16a34a;
            box-shadow: 0 0 0 2px rgba(22, 163, 74, 0.15);
        }
        
        .attending-staff {
            background: linear-gradient(135deg, #fef3c7 0%, #fef08a 100%);
            padding: 16px 20px;
            border-radius: 10px;
            margin-bottom: 30px;
            font-size: 14px;
            border-left: 4px solid #fbbf24;
            color: #78350f;
            font-weight: 600;
            box-shadow: 0 2px 10px rgba(251, 191, 36, 0.2);
        }
        
        .attending-staff strong {
            color: #92400e;
            font-weight: 800;
        }
        
        .action-buttons {
            display: flex;
            gap: 15px;
            justify-content: flex-end;
            align-items: center;
            padding: 30px 0 20px 0;
            border-top: 2px solid #f0fdf4;
            margin-top: 30px;
        }
        
        .btn-cancel,
        .btn-submit {
            padding: 12px 28px;
            border-radius: 8px;
            cursor: pointer;
            text-decoration: none;
            font-weight: 700;
            font-size: 13px;
            transition: all 0.3s ease;
            border: none;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
        }
        
        .btn-cancel {
            background: #f3f4f6;
            color: #374151;
            border: 2px solid #d1d5db;
        }
        
        .btn-cancel:hover {
            background: #e5e7eb;
            border-color: #9ca3af;
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
        }
        
        .btn-submit {
            background: linear-gradient(135deg, #16a34a 0%, #15803d 100%);
            color: white;
            box-shadow: 0 4px 15px rgba(22, 163, 74, 0.3);
        }
        
        .btn-submit:hover {
            transform: translateY(-3px);
            box-shadow: 0 6px 20px rgba(22, 163, 74, 0.4);
            background: linear-gradient(135deg, #15803d 0%, #166534 100%);
        }
        
        .btn-submit:active {
            transform: translateY(-1px);
        }
        
        .error-message {
            background: linear-gradient(135deg, #fee2e2 0%, #fecaca 100%);
            color: #7f1d1d;
            padding: 16px 18px;
            border-radius: 8px;
            margin-bottom: 20px;
            border-left: 4px solid #dc2626;
            font-weight: 600;
            box-shadow: 0 2px 10px rgba(220, 38, 38, 0.2);
        }
    </style>
</head>
<body>
    <!-- Sidebar Navigation -->
    
    <nav class="navbar" <?php echo $isIframe ? 'style="display:none;"' : ''; ?>>
        <div class="navbar-brand"><i class="fas fa-stethoscope"></i> Consultation & Treatment Logs</div>
        <div class="navbar-right">
            <a href="../../auth/logout.php" class="logout-btn">Logout</a>
        </div>
    </nav>
    
    <div style="padding: 15px 30px; border-bottom: 1px solid #e0e0e0; background: #f9fafb; <?php echo $isIframe ? 'display:none;' : ''; ?>">
        <a href="../../dashboard.php" style="color: #2E6F40; text-decoration: none; font-weight: 600;">← Back to Main Dashboard</a>
    </div>
    
    <div class="container" <?php echo $isIframe ? 'style="padding: 0; margin: 0; max-width: 100%;"' : ''; ?>>
        <h1 class="page-title" <?php echo $isIframe ? 'style="display:none;"' : ''; ?>><i class="fas fa-stethoscope"></i> New Consultation & Treatment Log</h1>
        
        <?php if ($error): ?>
            <div class="error-message"><?php echo htmlspecialchars($error); ?></div>
        <?php endif; ?>
        
        <form method="POST">
            <!-- Patient Info -->
            <div class="patient-info">
                <div class="patient-info-row">
                    <div class="form-group">
                        <label><i class="fas fa-user"></i> Patient Name</label>
                        <select name="student_id" required onchange="updatePatientInfo(this)">
                            <option value="">-- Select Patient --</option>
                            <?php foreach ($students as $student): ?>
                                <option value="<?php echo htmlspecialchars($student['student_id']); ?>" data-name="<?php echo htmlspecialchars($student['full_name']); ?>" data-id="<?php echo htmlspecialchars($student['id']); ?>">
                                    <?php echo htmlspecialchars($student['student_id'] . ' - ' . $student['full_name']); ?>
                                </option>
                            <?php endforeach; ?>
                        </select>
                    </div>
                </div>
                <div class="patient-info-row">
                    <div class="form-group">
                        <label><i class="fas fa-calendar-alt"></i> Date & Time of Visit</label>
                        <input type="datetime-local" name="visit_datetime" value="<?php echo date('Y-m-d\TH:i'); ?>" required>
                    </div>
                </div>
            </div>
            
            <!-- Section 1: Clinic Visit Details -->
            <div class="section-box">
                <div class="section-title"><i class="fas fa-clipboard"></i> Clinic Visit Details</div>
                
                <div class="form-row full">
                    <div class="form-group">
                        <label>Chief Complaint / Symptoms</label>
                        <textarea name="chief_complaint" required placeholder="[ Describe chief complaint and symptoms ]"></textarea>
                    </div>
                </div>
                
                <div>
                    <label style="font-weight: 700; font-size: 13px; display: block; margin-bottom: 15px; color: #15803d; text-transform: uppercase; letter-spacing: 0.3px;"><i class="fas fa-heartbeat" style="margin-right: 8px; color: #dc2626;"></i>Vital Signs (On Arrival)</label>
                    <div class="vital-signs">
                        <div class="vital-sign-group">
                            <label>BP:</label>
                            <div style="display: flex; gap: 5px;">
                                <input type="number" name="bp_systolic" placeholder="110" style="flex: 1;">
                                <span style="align-self: center;">/ </span>
                                <input type="number" name="bp_diastolic" placeholder="80" style="flex: 1;">
                            </div>
                        </div>
                        <div class="vital-sign-group">
                            <label>Temp:</label>
                            <input type="number" step="0.1" name="temperature" placeholder="37.5" name="temperature">
                        </div>
                        <div class="vital-sign-group">
                            <label>Pulse:</label>
                            <input type="number" name="pulse" placeholder="85 bpm">
                        </div>
                    </div>
                </div>
            </div>
            
            <!-- Section 2: Assessment & Treatment -->
            <div class="section-box">
                <div class="section-title"><i class="fas fa-stethoscope"></i> Assessment & Treatment</div>
                
                <div class="form-row full">
                    <div class="form-group">
                        <label>Initial Diagnosis</label>
                        <textarea name="diagnosis" placeholder="[ Tension Headache / Fatigue ]"></textarea>
                    </div>
                </div>
                
                <div class="form-row full">
                    <div class="form-group">
                        <label>Treatment Given / Procedure</label>
                        <textarea name="treatment" placeholder="[ Allowed patient to rest in clinic bed for 1 hour. Applied cold compress. ]"></textarea>
                    </div>
                </div>
            </div>
            
            <!-- Section 3: Medicine Dispensed -->
            <div class="section-box">
                <div class="section-title"><i class="fas fa-pills"></i> Medicine Dispensed</div>
                
                <div class="form-row">
                    <div class="form-group">
                        <label>Medicine Name</label>
                        <select name="medicine_id">
                            <option value="">-- No Medicine --</option>
                            <?php foreach ($medicines as $medicine): ?>
                                <option value="<?php echo htmlspecialchars($medicine['id']); ?>">
                                    <?php echo htmlspecialchars($medicine['medicine_name']); ?>
                                </option>
                            <?php endforeach; ?>
                        </select>
                    </div>
                    <div class="form-group">
                        <label>Quantity Issued</label>
                        <input type="number" name="medicine_quantity" placeholder="[ 1 ]" min="1">
                    </div>
                </div>
                
                <div class="form-row full">
                    <div class="form-group">
                        <label>Remarks / Instructions</label>
                        <textarea name="medicine_remarks" placeholder="[ Take after meals. Return if symptoms persist. ]"></textarea>
                    </div>
                </div>
            </div>
            
            <!-- Attending Staff -->
            <div class="attending-staff">
                <i class="fas fa-user-md"></i> <strong>Attending Staff:</strong> <?php echo htmlspecialchars($staffName); ?>
            </div>
            
            <!-- Action Buttons -->
            <div class="action-buttons">
                <a href="index.php" class="btn-cancel"><i class="fas fa-times"></i> Cancel</a>
                <button type="submit" class="btn-submit"><i class="fas fa-save"></i> Save Consultation</button>
            </div>
        </form>
    </div>
    
    <script>
        function updatePatientInfo(selectElement) {
            const selected = selectElement.options[selectElement.selectedIndex];
            // The patient info is already displayed through the form
        }
        
        // Convert datetime-local to separate date and time fields
        document.querySelector('form').addEventListener('submit', function(e) {
            const datetimeLocal = document.querySelector('input[name="visit_datetime"]').value;
            if (datetimeLocal) {
                const [date, time] = datetimeLocal.split('T');
                
                // Create hidden inputs for date and time
                const dateInput = document.createElement('input');
                dateInput.type = 'hidden';
                dateInput.name = 'visit_date';
                dateInput.value = date;
                
                const timeInput = document.createElement('input');
                timeInput.type = 'hidden';
                timeInput.name = 'visit_time';
                timeInput.value = time;
                
                this.appendChild(dateInput);
                this.appendChild(timeInput);
            }
        });
    </script>
</body>
</html>

