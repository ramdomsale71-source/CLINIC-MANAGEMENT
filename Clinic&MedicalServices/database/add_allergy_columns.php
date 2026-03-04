<?php
/**
 * Migration: Add separate allergy columns to medical_records table
 * Run this once to add drug_allergies, food_allergies, maintenance_meds columns
 */

require_once __DIR__ . '/../config/database.php';

try {
    // Check if columns already exist
    $stmt = $pdo->query("SHOW COLUMNS FROM medical_records LIKE 'drug_allergies'");
    if ($stmt->rowCount() > 0) {
        echo "✓ Allergy columns already exist\n";
        exit;
    }
    
    // Add the three new allergy columns
    $pdo->exec("ALTER TABLE medical_records 
                ADD COLUMN drug_allergies TEXT AFTER allergies,
                ADD COLUMN food_allergies TEXT AFTER drug_allergies,
                ADD COLUMN maintenance_meds TEXT AFTER food_allergies");
    
    echo "✓ Successfully added drug_allergies, food_allergies, and maintenance_meds columns\n";
    
} catch (PDOException $e) {
    echo "✗ Error: " . $e->getMessage() . "\n";
    error_log($e->getMessage());
}
?>
