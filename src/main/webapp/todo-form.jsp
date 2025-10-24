<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>
        <c:choose>
            <c:when test="${not empty todo}">Modifier la tâche</c:when>
            <c:otherwise>Modifier la tâche</c:otherwise>
        </c:choose>
    </title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link href="css/modern-theme.css" rel="stylesheet">
    <style>

        * {
            font-family: 'Inter', sans-serif;
        }
        
        body {
            background: linear-gradient(135deg, #f8fafc 0%, #e2e8f0 50%, #cbd5e1 100%);
            min-height: 100vh;
        }
        
        .sidebar {
            background: linear-gradient(180deg, #ffffff 0%, #f8fafc 100%);
            border-right: 1px solid var(--secondary-gray-200);
            box-shadow: var(--shadow-md);
        }
        
        .main-content {
            background: transparent;
        }
        
        .header {
            background: rgba(255, 255, 255, 0.9);
            backdrop-filter: blur(10px);
            border-bottom: 1px solid var(--secondary-gray-200);
        }
        
        .form-container {
            background: rgba(255, 255, 255, 0.8);
            backdrop-filter: blur(20px);
            border-radius: 24px;
            box-shadow: var(--shadow-xl);
            border: 1px solid rgba(255, 255, 255, 0.2);
            overflow: hidden;
        }
        
        .form-header {
            background: var(--gradient-primary);
            color: white;
            padding: 2rem;
            text-align: center;
            position: relative;
            overflow: hidden;
        }
        
        .form-header::before {
            content: '';
            position: absolute;
            top: -50%;
            left: -50%;
            width: 200%;
            height: 200%;
            background: radial-gradient(circle, rgba(255,255,255,0.1) 0%, transparent 70%);
            animation: float 6s ease-in-out infinite;
        }
        
        @keyframes float {
            0%, 100% { transform: translateY(0px) rotate(0deg); }
            50% { transform: translateY(-20px) rotate(180deg); }
        }
        
        .form-icon {
            width: 80px;
            height: 80px;
            background: rgba(255, 255, 255, 0.2);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 1rem;
            font-size: 2rem;
            backdrop-filter: blur(10px);
            border: 2px solid rgba(255, 255, 255, 0.3);
        }
        
        .form-body {
            padding: 2.5rem;
        }
        
        .form-group {
            margin-bottom: 1.5rem;
            position: relative;
        }
        
        .form-label {
            font-weight: 600;
            color: var(--text-primary);
            margin-bottom: 0.5rem;
            display: flex;
            align-items: center;
            font-size: 0.95rem;
        }
        
        .form-control {
            border: 2px solid var(--secondary-gray-200);
            border-radius: 12px;
            padding: 0.75rem 1rem;
            font-size: 1rem;
            transition: all 0.3s ease;
            background: rgba(255, 255, 255, 0.8);
            backdrop-filter: blur(10px);
        }
        
        .form-control:focus {
            border-color: var(--primary-blue);
            box-shadow: 0 0 0 0.2rem rgba(99, 102, 241, 0.25);
            background: rgba(255, 255, 255, 0.95);
            transform: translateY(-2px);
        }
        
        .form-control.is-warning {
            border-color: var(--warning-color);
            box-shadow: 0 0 0 0.2rem rgba(245, 158, 11, 0.25);
        }
        
        .form-control.is-danger {
            border-color: var(--danger-color);
            box-shadow: 0 0 0 0.2rem rgba(239, 68, 68, 0.25);
        }
        
        .form-text {
            font-size: 0.8rem;
            color: var(--text-secondary);
            margin-top: 0.25rem;
        }
        
        .char-counter {
            position: absolute;
            right: 0.75rem;
            top: 50%;
            transform: translateY(-50%);
            font-size: 0.75rem;
            color: var(--text-secondary);
            background: rgba(255, 255, 255, 0.9);
            padding: 0.25rem 0.5rem;
            border-radius: 6px;
            backdrop-filter: blur(10px);
        }
        
        .btn-modern {
            border-radius: 12px;
            font-weight: 600;
            padding: 0.75rem 1.5rem;
            transition: all 0.3s ease;
            border: none;
            position: relative;
            overflow: hidden;
        }
        
        .btn-modern::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(90deg, transparent, rgba(255,255,255,0.2), transparent);
            transition: left 0.5s;
        }
        
        .btn-modern:hover::before {
            left: 100%;
        }
        
        .btn-modern:hover {
            transform: translateY(-2px);
            box-shadow: var(--shadow-md);
        }
        
        .btn-primary-modern {
            background: var(--gradient-primary);
            color: white;
            box-shadow: var(--shadow-sm);
        }
        
        .btn-secondary-modern {
            background: rgba(255, 255, 255, 0.8);
            color: var(--text-primary);
            border: 2px solid var(--secondary-gray-200);
            backdrop-filter: blur(10px);
        }
        
        .btn-secondary-modern:hover {
            background: rgba(255, 255, 255, 0.95);
            border-color: var(--primary-blue);
            color: var(--primary-blue);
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
            background: rgba(255, 255, 255, 0.1);
            border-radius: 50%;
            animation: floatAround 8s linear infinite;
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
            left: 80%;
            animation-delay: 2s;
        }
        
        .floating-element:nth-child(3) {
            width: 25px;
            height: 25px;
            top: 80%;
            left: 20%;
            animation-delay: 4s;
        }
        
        @keyframes floatAround {
            0% { transform: translateY(0px) rotate(0deg); opacity: 0; }
            10% { opacity: 1; }
            90% { opacity: 1; }
            100% { transform: translateY(-100px) rotate(360deg); opacity: 0; }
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
            background: var(--gradient-primary);
            width: 0%;
            transition: width 0.3s ease;
        }
        
        .user-avatar {
            background: linear-gradient(135deg, var(--primary-blue) 0%, var(--primary-blue-light) 100%);
            border-radius: 50%;
            width: 60px;
            height: 60px;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 24px;
            margin: 0 auto 16px;
        }
        
        .nav-link {
            border-radius: 8px;
            margin: 4px 0;
            padding: 12px 16px;
            transition: all 0.3s ease;
            color: var(--text-primary);
            display: block;
            text-decoration: none;
            font-weight: 500;
        }
        
        .nav-link:hover {
            background: var(--primary-blue);
            color: white;
            transform: translateX(4px);
        }
        
        .nav-link.active {
            background: var(--primary-blue);
            color: white;
        }
        
        .nav-link.logout {
            color: var(--danger-color);
            font-weight: 600;
        }
        
        .nav-link.logout:hover {
            background: var(--danger-color);
            color: white;
            transform: translateX(4px);
        }
        
        .alert-modern {
            border-radius: 12px;
            border: none;
            backdrop-filter: blur(10px);
            box-shadow: var(--shadow-sm);
        }
        
        .alert-danger-modern {
            background: rgba(239, 68, 68, 0.1);
            color: var(--danger-color);
            border-left: 4px solid var(--danger-color);
        }
        
    </style>
</head>
<body>
    <!-- Progress Indicator -->
    <div class="progress-indicator">
        <div class="progress-bar" id="progressBar"></div>
    </div>

    <div class="container-fluid">
        <div class="row min-vh-100">
            <!-- Sidebar -->
            <div class="col-md-3 col-lg-2 sidebar p-0">
                <div class="p-4">
                    <div class="text-center mb-5">
                        <div class="user-avatar">
                            <i class="fas fa-clipboard-check"></i>
                        </div>
                        <h4 class="fw-bold text-primary mb-2">Todo List</h4>
                        <p class="small" style="color: var(--text-secondary);">Gestion de tâches</p>
                    </div>
                    
                    <!-- User Info -->
                    <div class="text-center mb-4 p-3" style="background: rgba(99, 102, 241, 0.1); border-radius: 12px;">
                        <div class="user-avatar" style="width: 50px; height: 50px; font-size: 20px;">
                            <i class="fas fa-user-circle"></i>
                        </div>
                        <h6 class="fw-semibold mb-1" style="color: var(--text-primary);"><c:out value="${sessionScope.fullname}" /></h6>
                        <small class="text-muted">@<c:out value="${sessionScope.username}" /></small>
                    </div>
                    
                    <!-- Navigation -->
                    <nav class="nav flex-column">
                        <a class="nav-link" href="list-todo">
                            <i class="fas fa-tasks me-3"></i>Mes Tâches
                        </a>
                        <a class="nav-link active" href="todo?action=new">
                            <i class="fas fa-plus-circle me-3"></i>Nouvelle Tâche
                        </a>
                        <hr class="my-3" style="border-color: var(--secondary-gray-200);">
                        <a class="nav-link logout" href="logout">
                            <i class="fas fa-power-off me-3"></i>Déconnexion
                        </a>
                    </nav>
                </div>
            </div>
            
            <!-- Main Content -->
            <div class="col-md-9 col-lg-10 main-content p-0">
                <!-- Header -->
                <div class="header p-4">
                    <div class="d-flex justify-content-between align-items-center">
                        <div>
                            <h2 class="mb-1 fw-bold" style="color: var(--text-primary);">
                                <i class="fas fa-<c:choose><c:when test="${not empty todo}">edit</c:when><c:otherwise>plus-circle</c:otherwise></c:choose> me-3 text-primary"></i>
                                <c:choose>
                                    <c:when test="${not empty todo}">Modifier la tâche</c:when>
                                    <c:otherwise>Nouvelle tâche</c:otherwise>
                                </c:choose>
                            </h2>
                            <p class="text-muted mb-0">
                                <c:choose>
                                    <c:when test="${not empty todo}">Modifiez les détails de votre tâche</c:when>
                                    <c:otherwise>Créez une nouvelle tâche pour rester organisé</c:otherwise>
                                </c:choose>
                            </p>
                        </div>
                        <a href="list-todo" class="btn btn-secondary-modern btn-modern">
                            <i class="fas fa-arrow-left me-2"></i>Retour
                        </a>
                    </div>
                </div>
                
                <!-- Content -->
                <div class="p-5">
                    <div class="row justify-content-center">
                        <div class="col-md-10 col-lg-8">
                            <div class="form-container">
                                <!-- Form Header -->
                                <div class="form-header">
                                    <div class="floating-elements">
                                        <div class="floating-element"></div>
                                        <div class="floating-element"></div>
                                        <div class="floating-element"></div>
                                    </div>
                                    <div class="form-icon">
                                        <i class="fas fa-<c:choose><c:when test="${not empty todo}">edit</c:when><c:otherwise>plus-circle</c:otherwise></c:choose>"></i>
                                    </div>
                                    <h3 class="fw-bold mb-2">
                                        <c:choose>
                                            <c:when test="${not empty todo}">Modifier la tâche</c:when>
                                            <c:otherwise>Créer une nouvelle tâche</c:otherwise>
                                        </c:choose>
                                    </h3>
                                    <p class="mb-0 opacity-75">
                                        <c:choose>
                                            <c:when test="${not empty todo}">Modifiez les détails de votre tâche</c:when>
                                            <c:otherwise>Remplissez les informations ci-dessous</c:otherwise>
                                        </c:choose>
                                    </p>
                                </div>
                                
                                <!-- Form Body -->
                                <div class="form-body">
                                    <!-- Messages d'erreur -->
                                    <c:if test="${not empty errorMessage}">
                                        <div class="alert alert-danger-modern alert-modern alert-dismissible fade show mb-4" role="alert">
                                            <i class="fas fa-exclamation-triangle me-2"></i>
                                            <c:out value="${errorMessage}" />
                                            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                                        </div>
                                    </c:if>

                                    <form action="todo" method="post" id="todoForm">
                                        <input type="hidden" name="action" value="save">
                                        <c:if test="${not empty todo}">
                                            <input type="hidden" name="id" value="${todo.id}">
                                        </c:if>

                                        <div class="form-group">
                                            <label for="title" class="form-label">
                                                <i class="fas fa-heading me-2 text-primary"></i>Titre de la tâche *
                                            </label>
                                            <input type="text" class="form-control" id="title" name="title" 
                                                   placeholder="✨ Entrez le titre de votre tâche" 
                                                   value="${todo.title}" required maxlength="100">
                                            <div class="char-counter" id="titleCounter">0/100</div>
                                            <div class="form-text">Maximum 100 caractères</div>
                                        </div>

                                        <div class="form-group">
                                            <label for="description" class="form-label">
                                                <i class="fas fa-align-left me-2 text-primary"></i>Description
                                            </label>
                                            <textarea class="form-control" id="description" name="description" 
                                                      rows="4" placeholder="📝 Décrivez votre tâche en détail (optionnel)" 
                                                      maxlength="255">${todo.description}</textarea>
                                            <div class="char-counter" id="descriptionCounter">0/255</div>
                                            <div class="form-text">Maximum 255 caractères</div>
                                        </div>

                                        <div class="form-group">
                                            <label for="targetDate" class="form-label">
                                                <i class="fas fa-calendar-day me-2 text-primary"></i>Date d'échéance
                                            </label>
                                            <input type="date" class="form-control" id="targetDate" name="targetDate" 
                                                   value="<c:choose>
                                                             <c:when test="${not empty todo}">
                                                                 <fmt:formatDate value="${todo.targetDateAsDate}" pattern="yyyy-MM-dd" />
                                                             </c:when>
                                                             <c:otherwise>
                                                                 <fmt:formatDate value="${com.todolist.todolist2.model.Todo.getTomorrowAsDate()}" pattern="yyyy-MM-dd" />
                                                             </c:otherwise>
                                                         </c:choose>">
                                            <div class="form-text">📅 Sélectionnez la date d'échéance</div>
                                        </div>

                                        <div class="d-grid gap-3 d-md-flex justify-content-md-end mt-4">
                                            <a href="list-todo" class="btn btn-secondary-modern btn-modern me-md-2">
                                                <i class="fas fa-times me-2"></i>Annuler
                                            </a>
                                            <button type="submit" class="btn btn-primary-modern btn-modern">
                                                <i class="fas fa-<c:choose><c:when test="${not empty todo}">save</c:when><c:otherwise>plus-circle</c:otherwise></c:choose> me-2"></i>
                                                <c:choose>
                                                    <c:when test="${not empty todo}">Modifier la tâche</c:when>
                                                    <c:otherwise>Créer la tâche</c:otherwise>
                                                </c:choose>
                                            </button>
                                        </div>
                                    </form>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Progress bar animation
        function updateProgress() {
            const title = document.getElementById('title').value.trim();
            const description = document.getElementById('description').value.trim();
            const targetDate = document.getElementById('targetDate').value;
            
            let progress = 0;
            if (title) progress += 40;
            if (description) progress += 30;
            if (targetDate) progress += 30;
            
            document.getElementById('progressBar').style.width = progress + '%';
        }

        // Form validation with modern feedback
        document.getElementById('todoForm').addEventListener('submit', function(e) {
            const title = document.getElementById('title').value.trim();
            const targetDate = document.getElementById('targetDate').value;
            let isValid = true;
            
            // Reset previous states
            document.querySelectorAll('.form-control').forEach(input => {
                input.classList.remove('is-danger', 'is-warning');
            });
            
            if (title === '') {
                document.getElementById('title').classList.add('is-danger');
                showToast('Le titre de la tâche est obligatoire !', 'error');
                document.getElementById('title').focus();
                isValid = false;
            }
            
            if (targetDate === '') {
                document.getElementById('targetDate').classList.add('is-danger');
                showToast('La date d\'échéance est obligatoire !', 'error');
                document.getElementById('targetDate').focus();
                isValid = false;
            }
            
            // Vérifier que la date n'est pas dans le passé
            if (targetDate) {
                const selectedDate = new Date(targetDate);
                const now = new Date();
                now.setHours(0, 0, 0, 0);
                
                if (selectedDate < now) {
                    document.getElementById('targetDate').classList.add('is-danger');
                    showToast('La date d\'échéance ne peut pas être dans le passé !', 'error');
                    document.getElementById('targetDate').focus();
                    isValid = false;
                }
            }
            
            if (!isValid) {
                e.preventDefault();
                return false;
            }
        });

        // Character counter with visual feedback
        function setupCharCounter(inputId, counterId, maxLength) {
            const input = document.getElementById(inputId);
            const counter = document.getElementById(counterId);
            
            input.addEventListener('input', function() {
                const currentLength = this.value.length;
                const remaining = maxLength - currentLength;
                
                counter.textContent = `\${currentLength}/\${maxLength}`;
                
                // Visual feedback
                if (remaining < 20) {
                    this.classList.add('is-warning');
                    counter.style.color = 'var(--warning-color)';
                } else if (remaining < 0) {
                    this.classList.add('is-danger');
                    counter.style.color = 'var(--danger-color)';
                } else {
                    this.classList.remove('is-warning', 'is-danger');
                    counter.style.color = 'var(--text-secondary)';
                }
                
                updateProgress();
            });
        }

        // Setup character counters
        setupCharCounter('title', 'titleCounter', 100);
        setupCharCounter('description', 'descriptionCounter', 255);

        // Date input change
        document.getElementById('targetDate').addEventListener('change', updateProgress);

        // Toast notification system
        function showToast(message, type = 'info') {
            const toast = document.createElement('div');
            toast.className = `toast-notification toast-\${type}`;
            toast.innerHTML = `
                <div class="toast-content">
                    <i class="fas fa-\${type === 'error' ? 'exclamation-triangle' : 'info-circle'} me-2"></i>
                    \${message}
                </div>
            `;
            
            // Add styles
            toast.style.cssText = `
                position: fixed;
                top: 20px;
                right: 20px;
                background: \${type === 'error' ? 'var(--danger-color)' : 'var(--primary-blue)'};
                color: white;
                padding: 1rem 1.5rem;
                border-radius: 12px;
                box-shadow: var(--shadow-xl);
                z-index: 9999;
                transform: translateX(100%);
                transition: transform 0.3s ease;
            `;
            
            document.body.appendChild(toast);
            
            // Animate in
            setTimeout(() => {
                toast.style.transform = 'translateX(0)';
            }, 100);
            
            // Auto remove
            setTimeout(() => {
                toast.style.transform = 'translateX(100%)';
                setTimeout(() => {
                    document.body.removeChild(toast);
                }, 300);
            }, 3000);
        }

        // Form field animations
        document.querySelectorAll('.form-control').forEach(input => {
            input.addEventListener('focus', function() {
                this.parentElement.style.transform = 'translateY(-2px)';
            });
            
            input.addEventListener('blur', function() {
                this.parentElement.style.transform = 'translateY(0)';
            });
        });

        // Auto-dismiss alerts after 5 seconds
        setTimeout(function() {
            const alerts = document.querySelectorAll('.alert');
            alerts.forEach(function(alert) {
                const bsAlert = new bootstrap.Alert(alert);
                bsAlert.close();
            });
        }, 5000);

        // Initialize progress on page load
        document.addEventListener('DOMContentLoaded', function() {
            updateProgress();
            
            // Animate form elements on load
            const formElements = document.querySelectorAll('.form-group');
            formElements.forEach((element, index) => {
                element.style.opacity = '0';
                element.style.transform = 'translateY(20px)';
                setTimeout(() => {
                    element.style.transition = 'all 0.5s ease';
                    element.style.opacity = '1';
                    element.style.transform = 'translateY(0)';
                }, index * 100);
            });
        });

    </script>
</body>
</html>
