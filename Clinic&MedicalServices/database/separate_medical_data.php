<?php
/**
 * Migration: Separate medical conditions and surgical history
 * Add surgical_history and medical_conditions columns
 */

require_once __DIR__ . '/../config/database.php';

try {
    // Check if columns already exist
    $stmt = $pdo->query("SHOW COLUMNS FROM medical_records LIKE 'surgical_history'");
    if ($stmt->rowCount() > 0) {
        echo "✓ Columns already exist\n";
        exit;
    }
    
    // Add the two new columns
    $pdo->exec("ALTER TABLE medical_records 
                ADD COLUMN surgical_history TEXT AFTER drug_allergies,
                ADD COLUMN medical_conditions TEXT AFTER surgical_history");
    
    echo "✓ Successfully added surgical_history and medical_conditions columns\n";
    
} catch (PDOException $e) {
    echo "✗ Error: " . $e->getMessage() . "\n";
    error_log($e->getMessage());
}
?>
