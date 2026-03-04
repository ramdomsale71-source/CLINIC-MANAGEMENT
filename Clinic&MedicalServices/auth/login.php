<?php
/**
 * Login Page
 * Session-based Authentication with Password Hashing
 */

// Start session
session_start();

// If already logged in, redirect
if (isset($_SESSION['user_id'])) {
    header('Location: ../dashboard.php');
    exit();
}

// Include config
require_once '../config/database.php';
require_once '../config/constants.php';
require_once '../includes/functions.php';

$error = '';
$username = '';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Sanitize input
    $username = sanitize($_POST['username'] ?? '');
    $password = $_POST['password'] ?? '';
    
    // Validate input
    if (empty($username) || empty($password)) {
        $error = 'Username and password are required';
    } else {
        try {
            // Prepare statement to prevent SQL injection
            $stmt = $pdo->prepare('SELECT id, username, password, role, full_name FROM users WHERE username = ? AND status = ?');
            $stmt->execute([$username, 'Active']);
            $user = $stmt->fetch();
            
            if ($user && password_verify($password, $user['password'])) {
                // Valid credentials
                $_SESSION['user_id'] = $user['id'];
                $_SESSION['username'] = $user['username'];
                $_SESSION['role'] = $user['role'];
                $_SESSION['full_name'] = $user['full_name'];
                
                // Log activity
                logActivity($user['id'], 'LOGIN', 'User logged in', $pdo);
                
                // Redirect to dashboard
                header('Location: ../dashboard.php');
                exit();
            } else {
                // Invalid credentials
                $error = 'Invalid username or password';
                
                // Log failed attempt
                logActivity(null, 'LOGIN_FAILED', 'Failed login attempt for user: ' . $username, $pdo);
            }
        } catch (PDOException $e) {
            $error = 'An error occurred. Please try again later.';
            error_log($e->getMessage());
        }
    }
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login - Clinic & Medical Services System</title>
    
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    
    <!-- Modern CSS -->
    <link rel="stylesheet" href="../assets/css/modern-template.css">
    <link rel="stylesheet" href="../assets/css/style-modern.css">
    
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Inter', sans-serif;
        }

        body {
            background: linear-gradient(180deg, #f0fdf4 0%, #dcfce7 50%, #bbf7d0 100%);
            background-attachment: fixed;
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 40px 20px;
        }
        
        .login-page {
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            background: linear-gradient(180deg, #f0fdf4 0%, #dcfce7 50%, #bbf7d0 100%);
            padding: 40px 20px;
        }

        .login-card {
            background: white;
            border-radius: 24px;
            padding: 40px 32px;
            width: 100%;
            max-width: 440px;
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.1);
            animation: slideUp 0.4s ease;
        }

        @keyframes slideUp {
            from { 
                opacity: 0; 
                transform: translateY(30px); 
            }
            to { 
                opacity: 1; 
                transform: translateY(0); 
            }
        }

        .login-logo {
            width: 72px;
            height: 72px;
            background: linear-gradient(135deg, #16a34a 0%, #15803d 100%);
            border-radius: 16px;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 20px;
            box-shadow: 0 8px 24px rgba(22, 163, 74, 0.3);
        }

        .login-logo i {
            color: white;
            font-size: 36px;
        }

        .login-title {
            text-align: center;
            margin-bottom: 28px;
        }

        .login-title h1 {
            font-size: 24px;
            font-weight: 800;
            color: #1f2937;
            margin-bottom: 6px;
            letter-spacing: -0.5px;
        }

        .login-title p {
            font-size: 13px;
            color: #6b7280;
        }

        .input-group {
            margin-bottom: 18px;
        }

        .input-label {
            display: block;
            font-size: 14px;
            font-weight: 600;
            color: #374151;
            margin-bottom: 8px;
        }

        .input-wrapper {
            position: relative;
        }

        .input-field {
            width: 100%;
            padding: 12px 14px;
            border: 2px solid #e5e7eb;
            border-radius: 10px;
            font-size: 14px;
            color: #1f2937;
            background: white;
            transition: all 0.2s;
            outline: none;
            min-height: 44px;
            font-family: 'Inter', sans-serif;
        }

        .input-field:focus {
            border-color: #16a34a;
            box-shadow: 0 0 0 3px rgba(22, 163, 74, 0.1);
        }

        .input-field::placeholder {
            color: #9ca3af;
        }

        .input-icon {
            position: absolute;
            left: 14px;
            top: 50%;
            transform: translateY(-50%);
            color: #9ca3af;
            font-size: 16px;
            pointer-events: none;
        }

        .input-icon-right {
            position: absolute;
            right: 18px;
            top: 50%;
            transform: translateY(-50%);
            color: #9ca3af;
            font-size: 18px;
            cursor: pointer;
            transition: color 0.2s;
        }

        .input-icon-right:hover {
            color: #6b7280;
        }

        .login-options {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 16px;
            gap: 8px;
        }

        .remember-me {
            display: flex;
            align-items: center;
            gap: 8px;
            cursor: pointer;
            font-size: 13px;
            color: #6b7280;
        }

        .remember-me input[type="checkbox"] {
            width: 20px;
            height: 20px;
            border: 2px solid #d1d5db;
            border-radius: 4px;
            accent-color: #16a34a;
            cursor: pointer;
        }

        .forgot-link {
            font-size: 13px;
            color: #16a34a;
            text-decoration: none;
            font-weight: 600;
            transition: all 0.2s;
        }

        .forgot-link:hover {
            color: #15803d;
            text-decoration: underline;
        }

        .signin-btn {
            width: 100%;
            padding: 14px;
            background: linear-gradient(135deg, #16a34a 0%, #15803d 100%);
            color: white;
            border: none;
            border-radius: 10px;
            font-size: 15px;
            font-weight: 700;
            cursor: pointer;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            margin-bottom: 18px;
            transition: all 0.3s;
            box-shadow: 0 4px 12px rgba(22, 163, 74, 0.3);
            min-height: 48px;
            font-family: 'Inter', sans-serif;
        }

        .signin-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(22, 163, 74, 0.4);
        }

        .signin-btn:active {
            transform: translateY(0);
        }

        .divider {
            display: flex;
            align-items: center;
            margin-bottom: 16px;
        }

        .divider::before,
        .divider::after {
            content: '';
            flex: 1;
            height: 1px;
            background: #e5e7eb;
        }

        .divider span {
            padding: 0 12px;
            font-size: 12px;
            color: #9ca3af;
        }

        .social-login {
            display: flex;
            gap: 12px;
            margin-bottom: 16px;
        }

        .social-btn {
            flex: 1;
            padding: 10px;
            border: 2px solid #e5e7eb;
            border-radius: 10px;
            background: white;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 6px;
            font-size: 12px;
            font-weight: 600;
            color: #374151;
            cursor: pointer;
            transition: all 0.2s;
            min-height: 40px;
            font-family: 'Inter', sans-serif;
        }

        .social-btn:hover {
            border-color: #d1d5db;
            background: #f9fafb;
        }

        .social-btn i {
            font-size: 14px;
        }

        .security-badges {
            display: flex;
            justify-content: center;
            gap: 12px;
            padding-top: 12px;
            border-top: 1px solid #f3f4f6;
        }

        .badge {
            display: flex;
            align-items: center;
            gap: 4px;
            font-size: 11px;
            color: #6b7280;
        }

        .badge i {
            color: #16a34a;
            font-size: 14px;
        }

        .error-message {
            background: #fee2e2;
            border-left: 4px solid #dc2626;
            color: #991b1b;
            padding: 12px;
            border-radius: 8px;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            gap: 10px;
            font-size: 13px;
            animation: slideDown 0.3s ease;
        }

        .error-message i {
            font-size: 18px;
        }

        @keyframes slideDown {
            from {
                opacity: 0;
                transform: translateY(-10px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        @media (max-width: 480px) {
            .login-card {
                padding: 28px 20px;
            }

            .login-title h1 {
                font-size: 20px;
            }

            .social-login {
                flex-direction: column;
            }

            .security-badges {
                flex-direction: row;
                flex-wrap: wrap;
                justify-content: center;
            }
        }
    </style>
</head>
<body>
    <div class="login-card">
        <div class="login-logo">
            <i class="fas fa-hospital-alt"></i>
        </div>

        <div class="login-title">
            <h1>Clinic & Medical Services</h1>
            <p>System Login</p>
        </div>

        <?php if ($error): ?>
            <div class="error-message">
                <i class="fa-solid fa-triangle-exclamation"></i>
                <span><?php echo htmlspecialchars($error); ?></span>
            </div>
        <?php endif; ?>

        <form method="POST" action="" id="loginForm">
            <div class="input-group">
                <label for="username" class="input-label">Username</label>
                <div class="input-wrapper">
                    <input 
                        type="text" 
                        id="username" 
                        name="username" 
                        class="input-field"
                        value="<?php echo htmlspecialchars($username); ?>" 
                        required
                        placeholder="Enter your username"
                        autofocus
                    >
                </div>
            </div>

            <div class="input-group">
                <label for="password" class="input-label">Password</label>
                <div class="input-wrapper">
                    <input 
                        type="password" 
                        id="password" 
                        name="password" 
                        class="input-field"
                        required
                        placeholder="Enter your password"
                    >
                    <i class="fas fa-eye input-icon-right" onclick="togglePasswordVisibility()" title="Show/Hide Password"></i>
                </div>
            </div>

            <div class="login-options">
                <label class="remember-me">
                    <input type="checkbox" name="remember_me">
                    <span>Remember me</span>
                </label>
                <a href="#" class="forgot-link" onclick="alert('Contact administrator to reset password'); return false;">
                    Forgot password?
                </a>
            </div>

            <button type="submit" class="signin-btn">
                <i class="fa-solid fa-arrow-right-to-bracket"></i> Sign In
            </button>
        </form>

        <div class="divider">
            <span>Or continue with</span>
        </div>

        <div class="social-login">
            <button type="button" class="social-btn" onclick="alert('Google login not available in demo'); return false;">
                <i class="fa-brands fa-google"></i> Google
            </button>
            <button type="button" class="social-btn" onclick="alert('Microsoft login not available in demo'); return false;">
                <i class="fa-brands fa-microsoft"></i> Microsoft
            </button>
        </div>

        <div class="security-badges">
            <div class="badge">
                <i class="fa-solid fa-lock"></i>
                <span>256-bit SSL</span>
            </div>
            <div class="badge">
                <i class="fa-solid fa-shield"></i>
                <span>Secure Login</span>
            </div>
            <div class="badge">
                <i class="fa-solid fa-user-shield"></i>
                <span>Privacy Protected</span>
            </div>
        </div>
    </div>

    <script>
        function togglePasswordVisibility() {
            const passwordInput = document.getElementById('password');
            const icon = event.target;
            
            if (passwordInput.type === 'password') {
                passwordInput.type = 'text';
                icon.classList.remove('fa-eye');
                icon.classList.add('fa-eye-slash');
            } else {
                passwordInput.type = 'password';
                icon.classList.remove('fa-eye-slash');
                icon.classList.add('fa-eye');
            }
        }
    </script>
</body>
</html>
