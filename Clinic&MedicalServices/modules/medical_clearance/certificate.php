<?php
/**
 * Medical Clearance Certificate - Print/View
 */

session_start();
require_once '../../config/database.php';
require_once '../../config/constants.php';
require_once '../../includes/functions.php';

// Prevent caching
header('Cache-Control: no-cache, no-store, must-revalidate, max-age=0');
header('Pragma: no-cache');
header('Expires: 0');

checkRoleAccess([ROLE_NURSE, ROLE_DOCTOR]);

$clearanceId = isset($_GET['id']) ? (int)$_GET['id'] : 0;
$clearance = null;
$student = null;
$issuer = null;

if ($clearanceId) {
    try {
        // Get clearance record
        $stmt = $pdo->prepare('
            SELECT c.*, s.full_name, s.student_id, s.course, u.full_name as issuer_name
            FROM medical_clearances c
            JOIN students s ON c.student_id = s.id
            LEFT JOIN users u ON c.issued_by = u.id
            WHERE c.id = ?
            LIMIT 1
        ');
        $stmt->execute([$clearanceId]);
        $clearance = $stmt->fetch();
        
        if (!$clearance) {
            die('Clearance record not found');
        }
    } catch (PDOException $e) {
        die('Database error: ' . $e->getMessage());
    }
}

if (!$clearance) {
    die('Invalid clearance ID');
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta http-equiv="cache-control" content="no-cache, no-store, must-revalidate">
    <meta http-equiv="pragma" content="no-cache">
    <meta http-equiv="expires" content="0">
    <title>Medical Clearance Certificate - <?php echo htmlspecialchars($clearance['full_name']); ?></title>
    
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
            padding: 60px 50px;
            color: #333;
            background: #ffffff;
            line-height: 1.6;
        }
        
        .print-button-container {
            position: sticky;
            top: 0;
            background: white;
            padding: 20px 0;
            margin-bottom: 30px;
            border-bottom: 1px solid #e8e8e8;
            display: flex;
            justify-content: flex-end;
            gap: 10px;
            z-index: 100;
        }
        
        .btn-print {
            background: linear-gradient(135deg, #2E6F40 0%, #253D2C 100%);
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 0px;
            font-size: 13px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            margin-right: 10px;
        }
        
        .btn-print:hover {
            background: #253D2C;
            transform: translateY(-1px);
        }
        
        .btn-close {
            background: #f0f0f0;
            color: #333;
            border: none;
            padding: 10px 20px;
            border-radius: 0px;
            font-size: 13px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
        }
        
        .btn-close:hover {
            background: #e0e0e0;
            transform: translateY(-1px);
        }
        
        .certificate-container {
            margin: 0;
            background: white;
        }
        
        .header {
            margin-bottom: 30px;
            border-bottom: 2px solid #f0f0f0;
            padding-bottom: 20px;
            text-align: center;
        }
        
        .clinic-name {
            font-size: 24px;
            font-weight: 700;
            margin-bottom: 5px;
            color: #253D2C;
        }
        
        .clinic-subtitle {
            font-size: 13px;
            margin-bottom: 5px;
            color: #68BA7F;
            font-weight: 500;
        }
        
        .title {
            font-size: 22px;
            font-weight: 700;
            color: #253D2C;
            margin: 30px 0 20px 0;
            text-align: center;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }
        
        .certificate-body {
            text-align: center;
            margin: 30px 0;
            line-height: 1.8;
        }
        
        .certificate-text {
            font-size: 14px;
            color: #333;
            margin-bottom: 15px;
        }
        
        .student-name {
            font-size: 24px;
            font-weight: 700;
            color: #253D2C;
            margin: 20px 0;
        }
        
        .student-info {
            margin: 20px 0;
            padding: 0;
            text-align: left;
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
        }
        
        .info-row {
            font-size: 13px;
        }
        
        .info-label {
            font-weight: 700;
            color: #666;
            text-transform: uppercase;
            font-size: 11px;
            letter-spacing: 0.5px;
            margin-bottom: 5px;
        }
        
        .info-value {
            font-size: 14px;
            color: #333;
            font-weight: 500;
        }
        
        .requirements-table {
            width: 100%;
            border-collapse: collapse;
            margin: 25px 0;
        }
        
        .requirements-table thead {
            background: #f8f9fa;
        }
        
        .requirements-table th {
            padding: 12px;
            text-align: left;
            font-weight: 700;
            color: #333;
            font-size: 12px;
            text-transform: uppercase;
            border-bottom: 2px solid #e0e0e0;
            letter-spacing: 0.5px;
        }
        
        .requirements-table td {
            padding: 12px;
            border-bottom: 1px solid #e0e0e0;
            font-size: 13px;
        }
        
        .requirements-table tbody tr:nth-child(even) {
            background: #f9fafb;
        }
        
        .requirement-status {
            font-weight: 700;
            font-size: 12px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }
        
        .status-passed {
            color: #155724;
        }
        
        .status-failed {
            color: #721c24;
        }
        
        .status-na {
            color: #383d41;
        }
        
        .findings-section {
            margin: 25px 0;
            padding: 0;
            text-align: left;
        }
        
        .findings-label {
            font-weight: 700;
            color: #333;
            text-transform: uppercase;
            font-size: 11px;
            letter-spacing: 0.5px;
            margin-bottom: 10px;
        }
        
        .findings-content {
            font-size: 14px;
            color: #555;
            line-height: 1.6;
        }
        
        .clearance-status {
            font-size: 16px;
            font-weight: 700;
            color: #155724;
            margin: 25px 0;
        }
        
        .validity {
            font-size: 12px;
            color: #666;
            margin-bottom: 15px;
        }
        
        .signature-area {
            margin-top: 50px;
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 40px;
            padding-top: 30px;
            border-top: 2px solid #e0e0e0;
        }
        
        .signature-block {
            text-align: center;
        }
        
        .signature-line {
            border-top: 2px solid #333;
            margin: 30px 0 8px 0;
            height: 0;
        }
        
        .signature-name {
            font-weight: 700;
            font-size: 12px;
            text-transform: uppercase;
        }
        
        .signature-role {
            font-size: 11px;
            color: #666;
            margin-top: 2px;
        }
        
        .footer {
            margin-top: 30px;
            font-size: 11px;
            color: #999;
            border-top: 1px solid #e0e0e0;
            padding-top: 20px;
            text-align: center;
        }
        
        .clearance-number {
            text-align: right;
            font-size: 11px;
            color: #999;
            margin-top: 15px;
        }
        
        @media print {
            body {
                background: white;
                padding: 0;
            }
            
            .print-button-container {
                display: none !important;
            }
            
            .section {
                page-break-inside: avoid;
            }
        }
        
        @media (max-width: 768px) {
            body {
                padding: 40px 20px;
            }
            
            .student-info {
                grid-template-columns: 1fr;
                gap: 15px;
            }
            
            .signature-area {
                grid-template-columns: 1fr;
                gap: 30px;
            }
            
            .print-button-container {
                padding: 15px 0;
                margin-bottom: 20px;
            }
        }
    </style>
</head>
<body>
    <div class="print-button-container">
        <button class="btn-print" onclick="window.print()">
            <i class="fas fa-print"></i> Print Certificate
        </button>
        <button class="btn-close" onclick="goBack()">
            <i class="fas fa-arrow-left"></i> Back
        </button>
    </div>
    
    <script>
        function goBack() {
            // Close window if opened from another window, otherwise redirect to medical clearance module
            if (window.opener) {
                window.close();
            } else {
                window.location.href = 'index.php';
            }
        }
    </script>
    
    <div class="certificate-container">
        <!-- Header -->
        <div class="header">
            <div class="clinic-name">CLINIC & MEDICAL SERVICES</div>
            <div class="clinic-subtitle">Medical Clearance Certificate</div>
        </div>
        
        <!-- Title -->
        <div class="title">Medical Clearance Certificate</div>
        
        <!-- Certificate Body -->
        <div class="certificate-body">
            <div class="certificate-text">
                This is to certify that:
            </div>
            
            <!-- Student Information -->
            <div class="student-name">
                <?php echo htmlspecialchars($clearance['full_name']); ?>
            </div>
            
            <div class="student-info">
                <div class="info-row">
                    <div class="info-label">Student ID</div>
                    <div class="info-value"><?php echo htmlspecialchars($clearance['student_id']); ?></div>
                </div>
                <div class="info-row">
                    <div class="info-label">Course</div>
                    <div class="info-value"><?php echo htmlspecialchars($clearance['course'] ?? '-'); ?></div>
                </div>
                <div class="info-row">
                    <div class="info-label">Clearance Purpose</div>
                    <div class="info-value"><?php echo htmlspecialchars($clearance['clearance_purpose']); ?></div>
                </div>
                <div class="info-row">
                    <div class="info-label">Status</div>
                    <div class="info-value" style="color: #155724; font-weight: 700;">
                        <i class="fas fa-check-circle" style="color: #28a745;"></i> CLEARED
                    </div>
                </div>
            </div>
            
            <!-- Health Requirements Status -->
            <div style="margin: 20px 0;">
                <div style="font-weight: 700; color: #333; text-transform: uppercase; font-size: 11px; letter-spacing: 0.5px; margin-bottom: 15px;">Health Requirements Review</div>
                <table class="requirements-table">
                    <thead>
                        <tr>
                            <th>Requirement</th>
                            <th style="text-align: center; width: 130px;">Status</th>
                            <th>Notes</th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr>
                            <td><strong>Physical Exam</strong></td>
                            <td style="text-align: center;">
                                <span class="requirement-status <?php echo 'status-' . ($clearance['physical_exam'] ?? 'na'); ?>">
                                    <?php 
                                    if ($clearance['physical_exam'] === 'passed') echo '✓ PASSED';
                                    elseif ($clearance['physical_exam'] === 'failed') echo '✗ FAILED';
                                    else echo 'N/A'; 
                                    ?>
                                </span>
                            </td>
                            <td>-</td>
                        </tr>
                        <tr>
                            <td><strong>Dental Checkup</strong></td>
                            <td style="text-align: center;">
                                <span class="requirement-status <?php echo 'status-' . ($clearance['dental_checkup'] ?? 'na'); ?>">
                                    <?php 
                                    if ($clearance['dental_checkup'] === 'passed') echo '✓ PASSED';
                                    elseif ($clearance['dental_checkup'] === 'failed') echo '✗ FAILED';
                                    else echo 'N/A'; 
                                    ?>
                                </span>
                            </td>
                            <td>-</td>
                        </tr>
                        <tr>
                            <td><strong>Chest X-Ray</strong></td>
                            <td style="text-align: center;">
                                <span class="requirement-status <?php echo 'status-' . ($clearance['chest_xray'] ?? 'na'); ?>">
                                    <?php 
                                    if ($clearance['chest_xray'] === 'passed') echo '✓ PASSED';
                                    elseif ($clearance['chest_xray'] === 'failed') echo '✗ FAILED';
                                    else echo 'N/A'; 
                                    ?>
                                </span>
                            </td>
                            <td>-</td>
                        </tr>
                        <tr>
                            <td><strong>Drug Test</strong></td>
                            <td style="text-align: center;">
                                <span class="requirement-status <?php echo 'status-' . ($clearance['drug_test'] ?? 'na'); ?>">
                                    <?php 
                                    if ($clearance['drug_test'] === 'passed') echo '✓ PASSED';
                                    elseif ($clearance['drug_test'] === 'failed') echo '✗ FAILED';
                                    else echo 'N/A'; 
                                    ?>
                                </span>
                            </td>
                            <td>-</td>
                        </tr>
                    </tbody>
                </table>
            </div>
            
            <?php if ($clearance['overall_findings']): ?>
            <div class="findings-section">
                <div class="findings-label">Overall Findings & Assessment</div>
                <div class="findings-content"><?php echo nl2br(htmlspecialchars($clearance['overall_findings'])); ?></div>
            </div>
            <?php endif; ?>
            
            <!-- Clearance Status -->
            <div class="clearance-status">
                <i class="fas fa-check-circle"></i> CLEARANCE GRANTED
            </div>
            
            <div class="validity">
                <strong>Issued:</strong> <?php echo date('F d, Y', strtotime($clearance['issued_at'])); ?><br>
                <strong>Valid Until:</strong> <?php echo date('F d, Y', strtotime($clearance['valid_until'])); ?>
            </div>
        </div>
        
        <!-- Signature Area -->
        <div class="signature-area">
            <div class="signature-block">
                <div class="signature-line"></div>
                <div class="signature-name"><?php echo htmlspecialchars($clearance['issuer_name'] ?? 'Medical Officer'); ?></div>
                <div class="signature-role">Healthcare Provider</div>
            </div>
            <div class="signature-block">
                <div style="padding: 30px; border: 2px dashed #ddd; text-align: center; color: #999;">
                    [Clinic Official Seal]
                </div>
            </div>
        </div>
        
        <!-- Footer -->
        <div class="footer">
            <i class="fas fa-hospital-alt"></i> Clinic & Medical Services | Medical Clearance System<br>
            This certificate is valid for the purpose stated above and is issued by the clinic medical professionals.
        </div>
        
        <div class="clearance-number">
            Certificate #<?php echo str_pad($clearance['id'], 8, '0', STR_PAD_LEFT); ?> • Issued <?php echo date('m/d/Y', strtotime($clearance['issued_at'])); ?>
        </div>
    </div>
</body>
</html>

