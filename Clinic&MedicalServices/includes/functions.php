<?php
/**
 * Global Functions for Clinic & Medical Services System
 */

/**
 * Start secure session
 */
function startSession() {
    if (session_status() === PHP_SESSION_NONE) {
        session_set_cookie_params(array(
            'lifetime' => SESSION_TIMEOUT,
            'path' => '/',
            'domain' => $_SERVER['HTTP_HOST'],
            'secure' => isset($_SERVER['HTTPS']) && $_SERVER['HTTPS'] === 'on',
            'httponly' => true,
            'samesite' => 'Strict'
        ));
        session_start();
    }
}

/**
 * Check if user is logged in
 */
function isLoggedIn() {
    return isset($_SESSION[SESSION_USER_ID]) && !empty($_SESSION[SESSION_USER_ID]);
}

/**
 * Get current user role
 */
function getUserRole() {
    return $_SESSION[SESSION_ROLE] ?? null;
}

/**
 * Check if user has required role
 */
function hasRole($requiredRole) {
    if (!isLoggedIn()) {
        return false;
    }
    
    if (is_array($requiredRole)) {
        return in_array(getUserRole(), $requiredRole);
    }
    
    return getUserRole() === $requiredRole;
}

/**
 * Redirect to login if not authenticated
 */
function requireAuth() {
    if (!isLoggedIn()) {
        header('Location: ' . BASE_URL . 'auth/login.php');
        exit();
    }
}

/**
 * Redirect with message
 */
function redirectWithMessage($url, $message, $type = 'success') {
    $_SESSION['message'] = $message;
    $_SESSION['message_type'] = $type;
    header('Location: ' . $url);
    exit();
}

/**
 * Display flash message
 */
function getFlashMessage() {
    if (isset($_SESSION['message'])) {
        $message = $_SESSION['message'];
        $type = $_SESSION['message_type'] ?? 'success';
        unset($_SESSION['message']);
        unset($_SESSION['message_type']);
        return ['text' => $message, 'type' => $type];
    }
    return null;
}

/**
 * Sanitize user input
 */
function sanitize($input) {
    return htmlspecialchars(trim($input), ENT_QUOTES, 'UTF-8');
}

/**
 * Validate email
 */
function isValidEmail($email) {
    return filter_var($email, FILTER_VALIDATE_EMAIL);
}

/**
 * Generate unique control number
 */
function generateControlNumber() {
    return 'CLR-' . date('Ymd') . '-' . strtoupper(uniqid());
}

/**
 * Log activity to audit table
 */
function logActivity($userId, $action, $description, $pdo) {
    try {
        $stmt = $pdo->prepare("
            INSERT INTO activity_logs (user_id, action, description, ip_address, created_at)
            VALUES (?, ?, ?, ?, NOW())
        ");
        $stmt->execute([$userId, $action, $description, $_SERVER['REMOTE_ADDR']]);
    } catch (PDOException $e) {
        // Log error silently
        error_log($e->getMessage());
    }
}

/**
 * Format date
 */
function formatDate($date) {
    return date('F d, Y', strtotime($date));
}

/**
 * Format date and time
 */
function formatDateTime($datetime) {
    return date('F d, Y - H:i A', strtotime($datetime));
}

/**
 * Check role access
 */
function checkRoleAccess($requiredRoles) {
    if (!isLoggedIn()) {
        header('Location: ' . BASE_URL . 'auth/login.php');
        exit();
    }
    
    if (!hasRole($requiredRoles)) {
        die('Access Denied. You do not have permission to access this page.');
    }
}

/**
 * Pagination
 */
function getPaginationData($totalRecords, $itemsPerPage = 10, $currentPage = 1) {
    $totalPages = ceil($totalRecords / $itemsPerPage);
    $offset = ($currentPage - 1) * $itemsPerPage;
    
    return [
        'total_records' => $totalRecords,
        'total_pages' => $totalPages,
        'current_page' => $currentPage,
        'items_per_page' => $itemsPerPage,
        'offset' => $offset
    ];
}

/**
 * Generate unique filename for uploads
 */
function generateUniqueFilename($originalFileName) {
    $extension = pathinfo($originalFileName, PATHINFO_EXTENSION);
    return uniqid() . '_' . time() . '.' . strtolower($extension);
}

/**
 * Validate file upload
 */
function validateFileUpload($file, $allowedExtensions = ['pdf', 'jpg', 'jpeg', 'png'], $maxSize = 5242880) {
    if (!isset($file) || $file['error'] !== UPLOAD_ERR_OK) {
        return ['success' => false, 'message' => 'File upload failed'];
    }
    
    $extension = strtolower(pathinfo($file['name'], PATHINFO_EXTENSION));
    
    if (!in_array($extension, $allowedExtensions)) {
        return ['success' => false, 'message' => 'Invalid file type'];
    }
    
    if ($file['size'] > $maxSize) {
        return ['success' => false, 'message' => 'File size exceeds limit'];
    }
    
    return ['success' => true, 'message' => 'File is valid'];
}
?>



