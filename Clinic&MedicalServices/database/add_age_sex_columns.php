<?php
/**
 * Migration: Add age and sex columns to medical_records table
 */

require_once __DIR__ . '/../config/database.php';

try {
    // Check if columns already exist
    $stmt = $pdo->query("SHOW COLUMNS FROM medical_records LIKE 'age'");
    if ($stmt->rowCount() > 0) {
        echo "✓ Columns already exist\n";
        exit;
    }
    
    // Add the two new columns after section
    $pdo->exec("ALTER TABLE medical_records 
                ADD COLUMN age INT AFTER section,
                ADD COLUMN sex ENUM('Male', 'Female', 'Other') AFTER age");
    
    echo "✓ Successfully added age and sex columns\n";
    
} catch (PDOException $e) {
    echo "✗ Error: " . $e->getMessage() . "\n";
    error_log($e->getMessage());
}
?>
