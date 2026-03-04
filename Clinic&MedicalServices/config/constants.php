<?php
/**
 * Application Constants
 */

// Base URL
define('BASE_URL', 'http://localhost/Clinic&MedicalServices/');

// Session timeout (in seconds)
define('SESSION_TIMEOUT', 3600);

// Upload directory
define('UPLOAD_DIR', realpath(__DIR__ . '/../assets/uploads/'));
define('UPLOAD_LIMIT', 5242880); // 5MB

// RBAC Roles
define('ROLE_NURSE', 'Nurse');
define('ROLE_DOCTOR', 'Doctor');
define('ROLE_ADMIN', 'Administrator');
define('ROLE_SUPPLY_OFFICER', 'Supply_Officer');

// Medical Record Status
define('STATUS_ACTIVE', 'Active');
define('STATUS_ARCHIVED', 'Archived');

// Clearance Status
define('CLEARANCE_PENDING', 'Pending');
define('CLEARANCE_APPROVED', 'Approved');
define('CLEARANCE_DENIED', 'Denied');

// Session variables
define('SESSION_USER_ID', 'user_id');
define('SESSION_USERNAME', 'username');
define('SESSION_ROLE', 'role');
define('SESSION_FULL_NAME', 'full_name');
?>
