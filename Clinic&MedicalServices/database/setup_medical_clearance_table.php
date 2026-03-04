<?php
/**
 * Setup Medical Clearance Table
 * Run this once to create the medical_clearances table
 */

require_once 'config/database.php';

try {
    // Check if table exists
    $checkTable = $pdo->query("SHOW TABLES LIKE 'medical_clearances'");
    if ($checkTable->rowCount() > 0) {
        echo "✓ medical_clearances table already exists\n";
    } else {
        // Create medical_clearances table
        $sql = "
        CREATE TABLE medical_clearances (
            id INT PRIMARY KEY AUTO_INCREMENT,
            student_id INT NOT NULL,
            clearance_purpose VARCHAR(100) NOT NULL COMMENT 'Annual Enrollment, Sports, Field Trip, OJT',
            physical_exam TINYINT(1) DEFAULT 0,
            dental_checkup TINYINT(1) DEFAULT 0,
            chest_xray TINYINT(1) DEFAULT 0,
            drug_test TINYINT(1) DEFAULT 0,
            overall_findings TEXT,
            valid_until DATE,
            issued_by INT,
            issued_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
            created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
            updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
            FOREIGN KEY (student_id) REFERENCES students(id) ON DELETE CASCADE,
            FOREIGN KEY (issued_by) REFERENCES users(id) ON DELETE SET NULL
        )
        ";
        
        $pdo->exec($sql);
        echo "✓ medical_clearances table created successfully\n";
    }
    
    // Insert sample data
    try {
        $checkSample = $pdo->query("SELECT COUNT(*) FROM medical_clearances");
        if ($checkSample->fetchColumn() == 0) {
            $sampleData = [
                [1, 'Annual Enrollment', 1, 1, 1, 0, 'Fit for enrollment. No restrictions.', date('Y-m-d', strtotime('+1 year')), 1],
                [2, 'Sports', 1, 1, 1, 1, 'Approved for athletic activities.', date('Y-m-d', strtotime('+1 year')), 1],
                [3, 'Field Trip', 1, 1, 1, 0, 'Cleared for field trip participation.', date('Y-m-d', strtotime('+1 year')), 2],
                [4, 'OJT', 1, 1, 1, 1, 'Ready for on-the-job training.', date('Y-m-d', strtotime('+1 year')), 2],
                [5, 'Annual Enrollment', 1, 0, 1, 0, 'Needs dental work completion before clearance.', date('Y-m-d', strtotime('+6 months')), 1],
            ];
            
            $stmt = $pdo->prepare("
                INSERT INTO medical_clearances 
                (student_id, clearance_purpose, physical_exam, dental_checkup, chest_xray, drug_test, overall_findings, valid_until, issued_by)
                VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)
            ");
            
            foreach ($sampleData as $data) {
                $stmt->execute($data);
            }
            
            echo "✓ 5 sample clearance records inserted\n";
        } else {
            echo "✓ Sample data already exists\n";
        }
    } catch (Exception $e) {
        echo "⚠ Could not insert sample data: " . $e->getMessage() . "\n";
    }
    
} catch (PDOException $e) {
    echo "✗ Error: " . $e->getMessage() . "\n";
    exit(1);
}

echo "\n✓ Medical Clearance module setup complete!\n";
?>
