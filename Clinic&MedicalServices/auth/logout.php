<?php
/**
 * Logout Page
 */

// Start session
session_start();

// Include config
require_once '../config/database.php';
require_once '../includes/functions.php';

// Log the logout activity before destroying session
if (isset($_SESSION['user_id'])) {
    try {
        require_once '../config/database.php';
        logActivity($_SESSION['user_id'], 'LOGOUT', 'User logged out', $pdo);
    } catch (Exception $e) {
        error_log($e->getMessage());
    }
}

// Destroy session
session_destroy();

// Redirect to login
header('Location: login.php?message=logged_out');
exit();
?>
