<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Inscription - Todo List</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <link href="css/modern-theme.css" rel="stylesheet">
    <style>
        body {
            background: linear-gradient(135deg, #f8fafc 0%, #e2e8f0 50%, #cbd5e1 100%);
            min-height: 100vh;
            position: relative;
        }
        
        body::before {
            content: '';
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: url('data:image/svg+xml,<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1000 1000"><defs><radialGradient id="a" cx="50%" cy="50%"><stop offset="0%" stop-color="%232563eb" stop-opacity="0.05"/><stop offset="100%" stop-color="%232563eb" stop-opacity="0"/></radialGradient></defs><circle cx="200" cy="200" r="200" fill="url(%23a)"/><circle cx="800" cy="300" r="300" fill="url(%23a)"/><circle cx="400" cy="700" r="250" fill="url(%23a)"/></svg>');
            pointer-events: none;
            z-index: -1;
        }
        
        .register-container {
            position: relative;
            z-index: 1;
        }
        
        .register-card {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(20px);
            border: 1px solid rgba(255, 255, 255, 0.2);
            border-radius: var(--border-radius-2xl);
            box-shadow: var(--shadow-2xl);
            overflow: hidden;
            position: relative;
        }
        
        .register-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: var(--bg-gradient);
        }
        
        .register-header {
            background: var(--bg-gradient-light);
            padding: var(--spacing-2xl);
            text-align: center;
            position: relative;
            overflow: hidden;
        }
        
        .register-header::before {
            content: '';
            position: absolute;
            top: -50%;
            left: -50%;
            width: 200%;
            height: 200%;
            background: radial-gradient(circle, rgba(37, 99, 235, 0.1) 0%, transparent 70%);
            animation: float 8s ease-in-out infinite;
        }
        
        .register-icon {
            width: 100px;
            height: 100px;
            background: var(--bg-gradient);
            border-radius: var(--border-radius-2xl);
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto var(--spacing-lg);
            font-size: var(--font-size-4xl);
            color: white;
            position: relative;
            z-index: 1;
            box-shadow: var(--shadow-blue);
        }
        
        .form-floating {
            position: relative;
            margin-bottom: var(--spacing-lg);
        }
        
        .form-floating .form-control {
            height: 60px;
            padding: 1rem 1rem 1rem 3rem;
            border: 2px solid var(--secondary-gray-200);
            border-radius: var(--border-radius-lg);
            background: var(--bg-primary);
            transition: all var(--transition-normal);
        }
        
        .form-floating .form-control:focus {
            border-color: var(--primary-blue);
            box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.1);
            padding-top: 1.625rem;
            padding-bottom: 0.625rem;
        }
        
        .form-floating .form-control:not(:placeholder-shown) {
            padding-top: 1.625rem;
            padding-bottom: 0.625rem;
        }
        
        .form-floating label {
            position: absolute;
            top: 0;
            left: 0;
            height: 100%;
            padding: 1rem 1rem 1rem 3rem;
            pointer-events: none;
            border: 2px solid transparent;
            transform-origin: 0 0;
            transition: all var(--transition-normal);
            color: var(--text-muted);
            display: flex;
            align-items: center;
        }
        
        .form-floating .form-control:focus ~ label,
        .form-floating .form-control:not(:placeholder-shown) ~ label {
            opacity: 0.65;
            transform: scale(0.85) translateY(-0.5rem) translateX(0.15rem);
            color: var(--primary-blue);
        }
        
        .input-icon {
            position: absolute;
            left: 1rem;
            top: 50%;
            transform: translateY(-50%);
            color: var(--text-muted);
            z-index: 3;
            transition: color var(--transition-normal);
        }
        
        .form-floating .form-control:focus ~ .input-icon {
            color: var(--primary-blue);
        }
        
        .password-toggle {
            position: absolute;
            right: 1rem;
            top: 50%;
            transform: translateY(-50%);
            background: none;
            border: none;
            color: var(--text-muted);
            cursor: pointer;
            z-index: 3;
            transition: color var(--transition-normal);
        }
        
        .password-toggle:hover {
            color: var(--primary-blue);
        }
        
        .register-btn {
            width: 100%;
            height: 60px;
            font-size: var(--font-size-lg);
            font-weight: 600;
            border-radius: var(--border-radius-lg);
            background: var(--bg-gradient);
            border: none;
            color: white;
            transition: all var(--transition-normal);
            position: relative;
            overflow: hidden;
        }
        
        .register-btn:hover {
            transform: translateY(-2px);
            box-shadow: var(--shadow-xl);
        }
        
        .register-btn:active {
            transform: translateY(0);
        }
        
        .divider {
            position: relative;
            text-align: center;
            margin: var(--spacing-xl) 0;
        }
        
        .divider::before {
            content: '';
            position: absolute;
            top: 50%;
            left: 0;
            right: 0;
            height: 1px;
            background: var(--secondary-gray-200);
        }
        
        .divider span {
            background: var(--bg-primary);
            padding: 0 var(--spacing-md);
            color: var(--text-muted);
            font-size: var(--font-size-sm);
        }
        
        .floating-elements {
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            pointer-events: none;
            overflow: hidden;
        }
        
        .floating-element {
            position: absolute;
            background: rgba(37, 99, 235, 0.1);
            border-radius: 50%;
            animation: float 6s ease-in-out infinite;
        }
        
        .floating-element:nth-child(1) {
            width: 20px;
            height: 20px;
            top: 20%;
            left: 10%;
            animation-delay: 0s;
        }
        
        .floating-element:nth-child(2) {
            width: 15px;
            height: 15px;
            top: 60%;
            right: 15%;
            animation-delay: 2s;
        }
        
        .floating-element:nth-child(3) {
            width: 25px;
            height: 25px;
            top: 80%;
            left: 20%;
            animation-delay: 4s;
        }
        
        .back-link {
            color: var(--text-muted);
            text-decoration: none;
            transition: color var(--transition-normal);
            display: inline-flex;
            align-items: center;
        }
        
        .back-link:hover {
            color: var(--primary-blue);
        }
        
        .alert-modern {
            border: none;
            border-radius: var(--border-radius-lg);
            padding: var(--spacing-md) var(--spacing-lg);
            margin-bottom: var(--spacing-lg);
            display: flex;
            align-items: center;
            font-weight: 500;
            animation: slideInDown 0.5s ease-out;
        }
        
        .password-strength {
            height: 4px;
            background: var(--secondary-gray-200);
            border-radius: var(--border-radius-full);
            margin-top: var(--spacing-xs);
            overflow: hidden;
        }
        
        .password-strength-bar {
            height: 100%;
            width: 0%;
            transition: all var(--transition-normal);
            border-radius: var(--border-radius-full);
        }
        
        .strength-weak { background: var(--danger-color); width: 25%; }
        .strength-fair { background: var(--warning-color); width: 50%; }
        .strength-good { background: var(--info-color); width: 75%; }
        .strength-strong { background: var(--success-color); width: 100%; }
        
        .form-text {
            font-size: var(--font-size-sm);
            color: var(--text-muted);
            margin-top: var(--spacing-xs);
            display: flex;
            align-items: center;
        }
        
        .form-text.success {
            color: var(--success-color);
        }
        
        .form-text.error {
            color: var(--danger-color);
        }
        
        @keyframes slideInDown {
            from {
                opacity: 0;
                transform: translateY(-20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
        
        .progress-indicator {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 4px;
            background: rgba(255, 255, 255, 0.2);
            z-index: 1000;
        }
        
        .progress-bar {
            height: 100%;
            background: var(--bg-gradient);
            width: 0%;
            transition: width var(--transition-normal);
        }
    </style>
</head>
<body>
    <!-- Progress Indicator -->
    <div class="progress-indicator">
        <div class="progress-bar" id="progressBar"></div>
    </div>

    <div class="container register-container">
        <div class="row justify-content-center min-vh-100 align-items-center py-3 py-md-5">
            <div class="col-12 col-sm-10 col-md-8 col-lg-7 col-xl-6">
                <div class="register-card">
                    <div class="floating-elements">
                        <div class="floating-element"></div>
                        <div class="floating-element"></div>
                        <div class="floating-element"></div>
                    </div>
                    
                    <!-- Header -->
                    <div class="register-header">
                        <div class="register-icon animate-float">
                            <i class="fas fa-user-plus"></i>
                        </div>
                        <h2 class="fw-bold mb-2 text-gradient">Inscription</h2>
                        <p class="text-muted mb-0">Créez votre compte pour commencer</p>
                    </div>
                    
                    <!-- Body -->
                    <div class="p-5">
                        <!-- Messages d'erreur -->
                        <c:if test="${not empty errorMessage}">
                            <div class="alert alert-danger alert-modern" role="alert">
                                <i class="fas fa-exclamation-triangle me-3"></i>
                                <c:out value="${errorMessage}" />
                                <button type="button" class="btn-close ms-auto" data-bs-dismiss="alert"></button>
                            </div>
                        </c:if>

                        <form action="register" method="post" id="registerForm">
                            <div class="row">
                                <div class="col-md-6">
                                    <div class="form-floating">
                                        <input type="text" class="form-control" id="fullname" name="fullname" 
                                               placeholder="Nom complet" required>
                                        <label for="fullname">Nom complet</label>
                                        <i class="fas fa-id-card input-icon"></i>
                                    </div>
                                </div>

                                <div class="col-md-6">
                                    <div class="form-floating">
                                        <input type="text" class="form-control" id="username" name="username" 
                                               placeholder="Nom d'utilisateur" required minlength="3">
                                        <label for="username">Nom d'utilisateur</label>
                                        <i class="fas fa-user input-icon"></i>
                                    </div>
                                    <div class="form-text">Minimum 3 caractères</div>
                                </div>
                            </div>

                            <div class="form-floating">
                                <input type="password" class="form-control" id="password" name="password" 
                                       placeholder="Mot de passe" required minlength="6">
                                <label for="password">Mot de passe</label>
                                <i class="fas fa-lock input-icon"></i>
                                <button type="button" class="password-toggle" id="togglePassword">
                                    <i class="fas fa-eye"></i>
                                </button>
                            </div>
                            <div class="password-strength">
                                <div class="password-strength-bar" id="strengthBar"></div>
                            </div>
                            <div class="form-text" id="strengthText">Minimum 6 caractères</div>

                            <div class="form-floating">
                                <input type="password" class="form-control" id="confirmPassword" name="confirmPassword" 
                                       placeholder="Confirmer le mot de passe" required>
                                <label for="confirmPassword">Confirmer le mot de passe</label>
                                <i class="fas fa-lock input-icon"></i>
                                <button type="button" class="password-toggle" id="toggleConfirmPassword">
                                    <i class="fas fa-eye"></i>
                                </button>
                            </div>
                            <div class="form-text" id="passwordMatch"></div>

                            <button type="submit" class="btn register-btn mb-4">
                                <i class="fas fa-user-plus me-2"></i>Créer mon compte
                            </button>
                        </form>

                        <div class="divider">
                            <span>ou</span>
                        </div>

                        <div class="text-center">
                            <p class="text-muted mb-3">Déjà un compte ?</p>
                            <a href="login" class="btn btn-outline-primary btn-lg w-100">
                                <i class="fas fa-sign-in-alt me-2"></i>Se connecter
                            </a>
                        </div>

                        <div class="text-center mt-4">
                            <a href="index.jsp" class="back-link">
                                <i class="fas fa-arrow-left me-2"></i>Retour à l'accueil
                            </a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Progress bar update
        function updateProgress() {
            const fullname = document.getElementById('fullname').value.trim();
            const username = document.getElementById('username').value.trim();
            const password = document.getElementById('password').value.trim();
            const confirmPassword = document.getElementById('confirmPassword').value.trim();
            
            let progress = 0;
            if (fullname) progress += 25;
            if (username && username.length >= 3) progress += 25;
            if (password && password.length >= 6) progress += 25;
            if (confirmPassword && password === confirmPassword) progress += 25;
            
            document.getElementById('progressBar').style.width = progress + '%';
        }

        // Password strength checker
        function checkPasswordStrength(password) {
            let strength = 0;
            let strengthText = '';
            
            if (password.length >= 6) strength++;
            if (password.length >= 8) strength++;
            if (/[A-Z]/.test(password)) strength++;
            if (/[a-z]/.test(password)) strength++;
            if (/[0-9]/.test(password)) strength++;
            if (/[^A-Za-z0-9]/.test(password)) strength++;
            
            const strengthBar = document.getElementById('strengthBar');
            const strengthTextEl = document.getElementById('strengthText');
            
            strengthBar.className = 'password-strength-bar';
            strengthTextEl.className = 'form-text';
            
            if (password.length === 0) {
                strengthText = 'Minimum 6 caractères';
            } else if (strength <= 2) {
                strengthBar.classList.add('strength-weak');
                strengthText = 'Faible';
                strengthTextEl.classList.add('error');
            } else if (strength <= 3) {
                strengthBar.classList.add('strength-fair');
                strengthText = 'Moyen';
            } else if (strength <= 4) {
                strengthBar.classList.add('strength-good');
                strengthText = 'Bon';
            } else {
                strengthBar.classList.add('strength-strong');
                strengthText = 'Très fort';
                strengthTextEl.classList.add('success');
            }
            
            strengthTextEl.textContent = strengthText;
        }

        // Password match checker
        function checkPasswordMatch() {
            const password = document.getElementById('password').value;
            const confirmPassword = document.getElementById('confirmPassword').value;
            const matchDiv = document.getElementById('passwordMatch');
            
            if (confirmPassword === '') {
                matchDiv.textContent = '';
                matchDiv.className = 'form-text';
            } else if (password === confirmPassword) {
                matchDiv.textContent = '✓ Les mots de passe correspondent';
                matchDiv.className = 'form-text success';
            } else {
                matchDiv.textContent = '✗ Les mots de passe ne correspondent pas';
                matchDiv.className = 'form-text error';
            }
        }

        // Event listeners
        document.getElementById('password').addEventListener('input', function() {
            checkPasswordStrength(this.value);
            checkPasswordMatch();
            updateProgress();
        });

        document.getElementById('confirmPassword').addEventListener('input', function() {
            checkPasswordMatch();
            updateProgress();
        });

        document.getElementById('fullname').addEventListener('input', updateProgress);
        document.getElementById('username').addEventListener('input', updateProgress);

        // Toggle password visibility
        document.getElementById('togglePassword').addEventListener('click', function() {
            const password = document.getElementById('password');
            const icon = this.querySelector('i');
            
            if (password.type === 'password') {
                password.type = 'text';
                icon.classList.remove('fa-eye');
                icon.classList.add('fa-eye-slash');
            } else {
                password.type = 'password';
                icon.classList.remove('fa-eye-slash');
                icon.classList.add('fa-eye');
            }
        });

        // Toggle confirm password visibility
        document.getElementById('toggleConfirmPassword').addEventListener('click', function() {
            const confirmPassword = document.getElementById('confirmPassword');
            const icon = this.querySelector('i');
            
            if (confirmPassword.type === 'password') {
                confirmPassword.type = 'text';
                icon.classList.remove('fa-eye');
                icon.classList.add('fa-eye-slash');
            } else {
                confirmPassword.type = 'password';
                icon.classList.remove('fa-eye-slash');
                icon.classList.add('fa-eye');
            }
        });

        // Form validation
        document.getElementById('registerForm').addEventListener('submit', function(e) {
            const fullname = document.getElementById('fullname').value.trim();
            const username = document.getElementById('username').value.trim();
            const password = document.getElementById('password').value.trim();
            const confirmPassword = document.getElementById('confirmPassword').value.trim();
            
            let isValid = true;
            let errorMessage = '';
            
            if (fullname === '') {
                errorMessage = 'Le nom complet est obligatoire';
                isValid = false;
            } else if (username.length < 3) {
                errorMessage = 'Le nom d\'utilisateur doit contenir au moins 3 caractères';
                isValid = false;
            } else if (password.length < 6) {
                errorMessage = 'Le mot de passe doit contenir au moins 6 caractères';
                isValid = false;
            } else if (password !== confirmPassword) {
                errorMessage = 'Les mots de passe ne correspondent pas';
                isValid = false;
            }
            
            if (!isValid) {
                e.preventDefault();
                showToast(errorMessage, 'error');
                return false;
            }
        });

        // Toast notification system
        function showToast(message, type = 'info') {
            const toast = document.createElement('div');
            toast.className = `toast-notification toast-` + type;
            toast.innerHTML = `
                <div class="toast-content">
                    <i class="fas fa-` + (type === 'error' ? 'exclamation-triangle' : 'info-circle') + ` me-2"></i>
                    ` + message + `
                </div>
            `;
            
            toast.style.cssText = `
                position: fixed;
                top: 20px;
                right: 20px;
                background: ` + (type === 'error' ? 'var(--danger-color)' : 'var(--primary-blue)') + `;
                color: white;
                padding: 1rem 1.5rem;
                border-radius: var(--border-radius-lg);
                box-shadow: var(--shadow-xl);
                z-index: 9999;
                transform: translateX(100%);
                transition: transform var(--transition-normal);
                font-weight: 500;
            `;
            
            document.body.appendChild(toast);
            
            setTimeout(() => {
                toast.style.transform = 'translateX(0)';
            }, 100);
            
            setTimeout(() => {
                toast.style.transform = 'translateX(100%)';
                setTimeout(() => {
                    if (document.body.contains(toast)) {
                        document.body.removeChild(toast);
                    }
                }, 300);
            }, 3000);
        }

        // Auto-dismiss alerts after 5 seconds
        setTimeout(function() {
            const alerts = document.querySelectorAll('.alert');
            alerts.forEach(function(alert) {
                const bsAlert = new bootstrap.Alert(alert);
                bsAlert.close();
            });
        }, 5000);

        // Animation d'entrée
        document.addEventListener('DOMContentLoaded', function() {
            const card = document.querySelector('.register-card');
            card.style.opacity = '0';
            card.style.transform = 'translateY(30px)';
            card.style.transition = 'all 0.6s ease-out';
            
            setTimeout(() => {
                card.style.opacity = '1';
                card.style.transform = 'translateY(0)';
            }, 100);
        });

        // Effet de focus sur les champs
        document.querySelectorAll('.form-control').forEach(input => {
            input.addEventListener('focus', function() {
                this.parentElement.style.transform = 'translateY(-2px)';
            });
            
            input.addEventListener('blur', function() {
                this.parentElement.style.transform = 'translateY(0)';
            });
        });
    </script>
</body>
</html>