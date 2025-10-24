<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Erreur - Todo List</title>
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
            background: url('data:image/svg+xml,<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1000 1000"><defs><radialGradient id="a" cx="50%" cy="50%"><stop offset="0%" stop-color="%23ef4444" stop-opacity="0.05"/><stop offset="100%" stop-color="%23ef4444" stop-opacity="0"/></radialGradient></defs><circle cx="200" cy="200" r="200" fill="url(%23a)"/><circle cx="800" cy="300" r="300" fill="url(%23a)"/><circle cx="400" cy="700" r="250" fill="url(%23a)"/></svg>');
            pointer-events: none;
            z-index: -1;
        }
        
        .error-container {
            position: relative;
            z-index: 1;
        }
        
        .error-card {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(20px);
            border: 1px solid rgba(255, 255, 255, 0.2);
            border-radius: var(--border-radius-2xl);
            box-shadow: var(--shadow-2xl);
            overflow: hidden;
            position: relative;
        }
        
        .error-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: linear-gradient(90deg, var(--danger-color), var(--warning-color));
        }
        
        .error-header {
            background: linear-gradient(135deg, rgba(239, 68, 68, 0.1) 0%, rgba(245, 158, 11, 0.1) 100%);
            padding: var(--spacing-3xl);
            text-align: center;
            position: relative;
            overflow: hidden;
        }
        
        .error-header::before {
            content: '';
            position: absolute;
            top: -50%;
            left: -50%;
            width: 200%;
            height: 200%;
            background: radial-gradient(circle, rgba(239, 68, 68, 0.1) 0%, transparent 70%);
            animation: float 8s ease-in-out infinite;
        }
        
        .error-icon {
            width: 120px;
            height: 120px;
            background: linear-gradient(135deg, var(--danger-color), var(--warning-color));
            border-radius: var(--border-radius-2xl);
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto var(--spacing-lg);
            font-size: var(--font-size-5xl);
            color: white;
            position: relative;
            z-index: 1;
            box-shadow: 0 8px 32px rgba(239, 68, 68, 0.3);
            animation: pulse 2s infinite;
        }
        
        .error-title {
            font-size: var(--font-size-4xl);
            font-weight: 800;
            background: linear-gradient(135deg, var(--danger-color), var(--warning-color));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            margin-bottom: var(--spacing-md);
        }
        
        .error-subtitle {
            font-size: var(--font-size-xl);
            color: var(--text-muted);
            margin-bottom: 0;
        }
        
        .error-message {
            background: rgba(239, 68, 68, 0.1);
            border: 1px solid rgba(239, 68, 68, 0.2);
            border-radius: var(--border-radius-lg);
            padding: var(--spacing-lg);
            margin: var(--spacing-xl) 0;
            display: flex;
            align-items: center;
            font-weight: 500;
            color: var(--danger-dark);
        }
        
        .debug-section {
            background: var(--secondary-gray-50);
            border: 1px solid var(--secondary-gray-200);
            border-radius: var(--border-radius-lg);
            padding: var(--spacing-lg);
            margin: var(--spacing-xl) 0;
        }
        
        .debug-toggle {
            background: var(--secondary-gray-200);
            border: none;
            border-radius: var(--border-radius-md);
            padding: var(--spacing-sm) var(--spacing-md);
            color: var(--text-secondary);
            font-size: var(--font-size-sm);
            cursor: pointer;
            transition: all var(--transition-normal);
        }
        
        .debug-toggle:hover {
            background: var(--secondary-gray-300);
            color: var(--text-primary);
        }
        
        .debug-content {
            margin-top: var(--spacing-md);
            font-family: 'Courier New', monospace;
            font-size: var(--font-size-sm);
            color: var(--text-secondary);
            background: var(--bg-primary);
            border: 1px solid var(--secondary-gray-200);
            border-radius: var(--border-radius-md);
            padding: var(--spacing-md);
        }
        
        .action-buttons {
            display: flex;
            gap: var(--spacing-md);
            flex-wrap: wrap;
            justify-content: center;
        }
        
        .action-btn {
            min-width: 200px;
            height: 60px;
            font-size: var(--font-size-lg);
            font-weight: 600;
            border-radius: var(--border-radius-lg);
            transition: all var(--transition-normal);
            position: relative;
            overflow: hidden;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        
        .action-btn-primary {
            background: var(--bg-gradient);
            color: white;
            border: none;
            box-shadow: var(--shadow-blue);
        }
        
        .action-btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: var(--shadow-xl);
            color: white;
        }
        
        .action-btn-secondary {
            background: var(--bg-primary);
            color: var(--text-primary);
            border: 2px solid var(--secondary-gray-200);
            box-shadow: var(--shadow-sm);
        }
        
        .action-btn-secondary:hover {
            background: var(--secondary-gray-50);
            border-color: var(--primary-blue);
            color: var(--primary-blue);
            transform: translateY(-1px);
            box-shadow: var(--shadow-md);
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
            background: rgba(239, 68, 68, 0.1);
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
        
        .contact-info {
            background: var(--secondary-gray-50);
            border-radius: var(--border-radius-lg);
            padding: var(--spacing-lg);
            margin-top: var(--spacing-xl);
            text-align: center;
        }
        
        .contact-info p {
            color: var(--text-muted);
            margin-bottom: 0;
        }
        
        @keyframes pulse {
            0%, 100% {
                transform: scale(1);
            }
            50% {
                transform: scale(1.05);
            }
        }
        
        .animate-bounce {
            animation: bounce 1s infinite;
        }
        
        @keyframes bounce {
            0%, 20%, 50%, 80%, 100% {
                transform: translateY(0);
            }
            40% {
                transform: translateY(-10px);
            }
            60% {
                transform: translateY(-5px);
            }
        }
    </style>
</head>
<body>
    <div class="container error-container">
        <div class="row justify-content-center min-vh-100 align-items-center py-3 py-md-5">
            <div class="col-12 col-sm-10 col-md-8 col-lg-6 col-xl-5">
                <div class="error-card">
                    <div class="floating-elements">
                        <div class="floating-element"></div>
                        <div class="floating-element"></div>
                        <div class="floating-element"></div>
                    </div>
                    
                    <!-- Header -->
                    <div class="error-header">
                        <div class="error-icon animate-bounce">
                            <i class="fas fa-exclamation-triangle"></i>
                        </div>
                        <h1 class="error-title">Oops !</h1>
                        <h3 class="error-subtitle">Une erreur est survenue</h3>
                    </div>
                    
                    <!-- Body -->
                    <div class="p-5">
                        <!-- Message d'erreur -->
                        <c:choose>
                            <c:when test="${not empty errorMessage}">
                                <div class="error-message">
                                    <i class="fas fa-info-circle me-3"></i>
                                    <c:out value="${errorMessage}" />
                                </div>
                            </c:when>
                            <c:otherwise>
                                <div class="error-message">
                                    <i class="fas fa-info-circle me-3"></i>
                                    Une erreur inattendue s'est produite. Veuillez réessayer.
                                </div>
                            </c:otherwise>
                        </c:choose>

                        <!-- Informations de débogage (en développement) -->
                        <c:if test="${not empty requestScope['javax.servlet.error.exception']}">
                            <div class="debug-section">
                                <button class="debug-toggle" onclick="toggleDebug()">
                                    <i class="fas fa-bug me-2"></i>Détails techniques
                                </button>
                                <div class="debug-content" id="debugContent" style="display: none;">
                                    <div class="mb-2">
                                        <strong>Type d'erreur :</strong> ${requestScope['javax.servlet.error.exception']['class'].simpleName}
                                    </div>
                                    <div class="mb-2">
                                        <strong>Message :</strong> ${requestScope['javax.servlet.error.exception'].message}
                                    </div>
                                    <div class="mb-2">
                                        <strong>Code d'erreur :</strong> ${requestScope['javax.servlet.error.status_code']}
                                    </div>
                                    <div class="mb-2">
                                        <strong>URI demandée :</strong> ${requestScope['javax.servlet.error.request_uri']}
                                    </div>
                                    <div class="mb-2">
                                        <strong>Méthode :</strong> ${requestScope['javax.servlet.error.request_method']}
                                    </div>
                                    <div class="mb-0">
                                        <strong>Timestamp :</strong> ${requestScope['javax.servlet.error.timestamp']}
                                    </div>
                                </div>
                            </div>
                        </c:if>

                        <!-- Actions -->
                        <div class="action-buttons">
                            <c:choose>
                                <c:when test="${not empty sessionScope.user}">
                                    <a href="list-todo" class="btn action-btn action-btn-primary">
                                        <i class="fas fa-home me-2"></i>Retour à mes tâches
                                    </a>
                                </c:when>
                                <c:otherwise>
                                    <a href="login" class="btn action-btn action-btn-primary">
                                        <i class="fas fa-sign-in-alt me-2"></i>Page de connexion
                                    </a>
                                </c:otherwise>
                            </c:choose>
                            
                            <a href="index.jsp" class="btn action-btn action-btn-secondary">
                                <i class="fas fa-arrow-left me-2"></i>Retour à l'accueil
                            </a>
                        </div>

                        <!-- Contact -->
                        <div class="contact-info">
                            <p class="mb-0">
                                <i class="fas fa-life-ring me-2"></i>
                                Si le problème persiste, contactez l'administrateur du système.
                            </p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Toggle debug information
        function toggleDebug() {
            const debugContent = document.getElementById('debugContent');
            const toggle = document.querySelector('.debug-toggle');
            
            if (debugContent.style.display === 'none') {
                debugContent.style.display = 'block';
                toggle.innerHTML = '<i class="fas fa-chevron-up me-2"></i>Masquer les détails';
            } else {
                debugContent.style.display = 'none';
                toggle.innerHTML = '<i class="fas fa-bug me-2"></i>Détails techniques';
            }
        }

        // Animation d'entrée
        document.addEventListener('DOMContentLoaded', function() {
            const card = document.querySelector('.error-card');
            card.style.opacity = '0';
            card.style.transform = 'translateY(30px)';
            card.style.transition = 'all 0.6s ease-out';
            
            setTimeout(() => {
                card.style.opacity = '1';
                card.style.transform = 'translateY(0)';
            }, 100);

            // Animation des boutons d'action
            const buttons = document.querySelectorAll('.action-btn');
            buttons.forEach((button, index) => {
                button.style.opacity = '0';
                button.style.transform = 'translateY(20px)';
                button.style.transition = 'all 0.5s ease-out';
                
                setTimeout(() => {
                    button.style.opacity = '1';
                    button.style.transform = 'translateY(0)';
                }, 300 + (index * 100));
            });
        });

        // Effet de survol sur les boutons
        document.querySelectorAll('.action-btn').forEach(button => {
            button.addEventListener('mouseenter', function() {
                this.style.transform = 'translateY(-2px) scale(1.02)';
            });
            
            button.addEventListener('mouseleave', function() {
                this.style.transform = 'translateY(0) scale(1)';
            });
        });

        // Auto-refresh optionnel (désactivé par défaut)
        // setTimeout(() => {
        //     window.location.reload();
        // }, 30000); // 30 secondes
    </script>
</body>
</html>