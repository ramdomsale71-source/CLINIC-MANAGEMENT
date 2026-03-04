-- ============================================
-- Clinic & Medical Services Database Schema
-- ============================================

CREATE DATABASE IF NOT EXISTS clinic_management_db;
USE clinic_management_db;

-- ============================================
-- 1. USERS TABLE (Authentication)
-- ============================================
CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    role ENUM('Nurse', 'Doctor', 'Administrator', 'Supply_Officer') NOT NULL,
    email VARCHAR(100),
    phone VARCHAR(15),
    status ENUM('Active', 'Inactive') DEFAULT 'Active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX (role),
    INDEX (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- 2. MEDICAL RECORDS TABLE (Module 1)
-- ============================================
CREATE TABLE medical_records (
    id INT PRIMARY KEY AUTO_INCREMENT,
    student_id VARCHAR(50) NOT NULL UNIQUE,
    full_name VARCHAR(100) NOT NULL,
    course_grade VARCHAR(100),
    section VARCHAR(50),
    date_of_birth DATE,
    age INT,
    sex ENUM('Male', 'Female', 'Other'),
    blood_type VARCHAR(5),
    allergies TEXT,
    medical_history TEXT,
    vaccination_record TEXT,
    emergency_contact VARCHAR(100),
    emergency_phone VARCHAR(15),
    status ENUM('Active', 'Archived') DEFAULT 'Active',
    created_by INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (created_by) REFERENCES users(id),
    INDEX (student_id),
    INDEX (full_name),
    INDEX (status),
    FULLTEXT INDEX (full_name, student_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- 3. CONSULTATIONS TABLE (Module 2)
-- ============================================
CREATE TABLE consultations (
    id INT PRIMARY KEY AUTO_INCREMENT,
    student_id VARCHAR(50) NOT NULL,
    visit_date DATETIME NOT NULL,
    reason TEXT NOT NULL,
    vital_signs TEXT,
    bp_systolic INT,
    bp_diastolic INT,
    temperature DECIMAL(5, 2),
    pulse INT,
    diagnosis TEXT,
    treatment TEXT,
    notes TEXT,
    created_by INT,
    reviewed_by INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (student_id) REFERENCES medical_records(student_id),
    FOREIGN KEY (created_by) REFERENCES users(id),
    FOREIGN KEY (reviewed_by) REFERENCES users(id),
    INDEX (student_id),
    INDEX (visit_date),
    INDEX (created_by)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- 4. MEDICINES TABLE (Module 3)
-- ============================================
CREATE TABLE medicines (
    id INT PRIMARY KEY AUTO_INCREMENT,
    medicine_name VARCHAR(100) NOT NULL,
    generic_name VARCHAR(100),
    quantity INT NOT NULL DEFAULT 0,
    unit VARCHAR(50),
    expiration_date DATE,
    low_stock_threshold INT DEFAULT 10,
    supplier VARCHAR(100),
    cost_per_unit DECIMAL(10, 2),
    status ENUM('Active', 'Inactive', 'Expired') DEFAULT 'Active',
    created_by INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (created_by) REFERENCES users(id),
    INDEX (medicine_name),
    INDEX (expiration_date),
    INDEX (status),
    FULLTEXT INDEX (medicine_name, generic_name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- 5. MEDICINE DISPENSING LOG TABLE
-- ============================================
CREATE TABLE medicine_dispensing_log (
    id INT PRIMARY KEY AUTO_INCREMENT,
    medicine_id INT NOT NULL,
    student_id VARCHAR(50) NOT NULL,
    consultation_id INT,
    quantity_dispensed INT NOT NULL,
    reason VARCHAR(255),
    dispensed_by INT,
    dispensed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (medicine_id) REFERENCES medicines(id),
    FOREIGN KEY (student_id) REFERENCES medical_records(student_id),
    FOREIGN KEY (consultation_id) REFERENCES consultations(id),
    FOREIGN KEY (dispensed_by) REFERENCES users(id),
    INDEX (medicine_id),
    INDEX (student_id),
    INDEX (dispensed_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- 6. MEDICAL CLEARANCE TABLE (Module 4)
-- ============================================
CREATE TABLE medical_clearance (
    id INT PRIMARY KEY AUTO_INCREMENT,
    student_id VARCHAR(50) NOT NULL,
    clearance_status ENUM('Pending', 'Approved', 'Denied') DEFAULT 'Pending',
    reason_for_clearance VARCHAR(255),
    control_number VARCHAR(100) UNIQUE,
    requested_by INT,
    approved_by INT,
    issued_date DATE,
    expiry_date DATE,
    remarks TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (student_id) REFERENCES medical_records(student_id),
    FOREIGN KEY (requested_by) REFERENCES users(id),
    FOREIGN KEY (approved_by) REFERENCES users(id),
    INDEX (student_id),
    INDEX (clearance_status),
    INDEX (control_number),
    INDEX (issued_date)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- 7. INCIDENT REPORTS TABLE (Module 5)
-- ============================================
CREATE TABLE incident_reports (
    id INT PRIMARY KEY AUTO_INCREMENT,
    student_id VARCHAR(50),
    incident_date DATETIME NOT NULL,
    location VARCHAR(255) NOT NULL,
    description TEXT NOT NULL,
    persons_involved TEXT,
    action_taken TEXT NOT NULL,
    severity ENUM('Minor', 'Moderate', 'Severe', 'Critical') DEFAULT 'Moderate',
    reported_by INT,
    reviewed_by INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (student_id) REFERENCES medical_records(student_id),
    FOREIGN KEY (reported_by) REFERENCES users(id),
    FOREIGN KEY (reviewed_by) REFERENCES users(id),
    INDEX (student_id),
    INDEX (incident_date),
    INDEX (severity),
    INDEX (reported_by)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- 8. DOCUMENT UPLOADS TABLE
-- ============================================
CREATE TABLE document_uploads (
    id INT PRIMARY KEY AUTO_INCREMENT,
    record_type VARCHAR(50),
    record_id INT,
    student_id VARCHAR(50),
    file_name VARCHAR(255) NOT NULL,
    file_path VARCHAR(500) NOT NULL,
    file_type VARCHAR(50),
    file_size INT,
    uploaded_by INT,
    uploaded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (uploaded_by) REFERENCES users(id),
    INDEX (student_id),
    INDEX (record_type),
    INDEX (uploaded_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- 9. ACTIVITY LOGS TABLE (Audit Trail)
-- ============================================
CREATE TABLE activity_logs (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    action VARCHAR(100) NOT NULL,
    description TEXT,
    ip_address VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id),
    INDEX (user_id),
    INDEX (action),
    INDEX (created_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- 10. SAMPLE DATA (Initial Users)
-- ============================================
INSERT INTO users (username, password, full_name, role, email, phone, status) VALUES
('nurse1', '$2y$10$T0JVSp8LYyuhPRpYYPsp7.RTuPur9.9wD/A.2Teiu8owISVc7laKO', 'Angelica Delacruz', 'Nurse', 'angelicadelacruz@educ.com', '09123456789', 'Active'),
('doctor1', '$2y$10$T0JVSp8LYyuhPRpYYPsp7.RTuPur9.9wD/A.2Teiu8owISVc7laKO', 'Dr. Juan Dela Cruz', 'Doctor', 'doctor1@clinic.local', '09198765432', 'Active'),
('admin1', '$2y$10$T0JVSp8LYyuhPRpYYPsp7.RTuPur9.9wD/A.2Teiu8owISVc7laKO', 'Admin User', 'Administrator', 'admin1@clinic.local', '09112233445', 'Active'),
('supply1', '$2y$10$T0JVSp8LYyuhPRpYYPsp7.RTuPur9.9wD/A.2Teiu8owISVc7laKO', 'Carlos Reyes', 'Supply_Officer', 'supply1@clinic.local', '09156667788', 'Active');

-- All demo accounts password: password123
-- Bcrypt hash: $2y$10$T0JVSp8LYyuhPRpYYPsp7.RTuPur9.9wD/A.2Teiu8owISVc7laKO
-- Change passwords after first login for security
