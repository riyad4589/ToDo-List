<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Todo List - Application de Gestion de Tâches Moderne</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <link href="css/modern-theme.css" rel="stylesheet">
    <style>
        .hero-section {
            background: linear-gradient(135deg, #2563eb 0%, #3b82f6 50%, #60a5fa 100%);
            position: relative;
            overflow: hidden;
        }
        
        .hero-section::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: url('data:image/svg+xml,<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1000 1000"><defs><radialGradient id="a" cx="50%" cy="50%"><stop offset="0%" stop-color="%23ffffff" stop-opacity="0.1"/><stop offset="100%" stop-color="%23ffffff" stop-opacity="0"/></radialGradient></defs><circle cx="200" cy="200" r="100" fill="url(%23a)"/><circle cx="800" cy="300" r="150" fill="url(%23a)"/><circle cx="400" cy="700" r="120" fill="url(%23a)"/></svg>');
            opacity: 0.3;
        }
        
        .floating-shapes {
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            pointer-events: none;
            overflow: hidden;
        }
        
        .floating-shape {
            position: absolute;
            background: rgba(255, 255, 255, 0.1);
            border-radius: 50%;
            animation: float 6s ease-in-out infinite;
        }
        
        .floating-shape:nth-child(1) {
            width: 80px;
            height: 80px;
            top: 20%;
            left: 10%;
            animation-delay: 0s;
        }
        
        .floating-shape:nth-child(2) {
            width: 120px;
            height: 120px;
            top: 60%;
            right: 15%;
            animation-delay: 2s;
        }
        
        .floating-shape:nth-child(3) {
            width: 60px;
            height: 60px;
            top: 80%;
            left: 20%;
            animation-delay: 4s;
        }
        
        .feature-card {
            background: var(--bg-primary);
            border: 1px solid var(--secondary-gray-200);
            border-radius: var(--border-radius-2xl);
            padding: var(--spacing-2xl);
            text-align: center;
            transition: all var(--transition-normal);
            position: relative;
            overflow: hidden;
        }
        
        .feature-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: var(--bg-gradient);
            transform: scaleX(0);
            transition: transform var(--transition-normal);
        }
        
        .feature-card:hover::before {
            transform: scaleX(1);
        }
        
        .feature-card:hover {
            transform: translateY(-8px);
            box-shadow: var(--shadow-2xl);
            border-color: var(--primary-blue-200);
        }
        
        .feature-icon {
            width: 80px;
            height: 80px;
            border-radius: var(--border-radius-2xl);
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto var(--spacing-lg);
            font-size: var(--font-size-3xl);
            position: relative;
            overflow: hidden;
        }
        
        .feature-icon::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: linear-gradient(45deg, transparent 30%, rgba(255, 255, 255, 0.2) 50%, transparent 70%);
            transform: translateX(-100%);
            transition: transform var(--transition-slow);
        }
        
        .feature-card:hover .feature-icon::before {
            transform: translateX(100%);
        }
        
        .stats-section {
            background: var(--bg-gradient-light);
            border-radius: var(--border-radius-2xl);
            padding: var(--spacing-3xl);
            margin: var(--spacing-3xl) 0;
        }
        
        .stat-item {
            text-align: center;
            padding: var(--spacing-lg);
        }
        
        .stat-number {
            font-size: var(--font-size-4xl);
            font-weight: 800;
            color: var(--primary-blue);
            margin-bottom: var(--spacing-sm);
        }
        
        .cta-section {
            background: var(--bg-primary);
            border-radius: var(--border-radius-2xl);
            padding: var(--spacing-3xl);
            text-align: center;
            box-shadow: var(--shadow-xl);
            border: 1px solid var(--secondary-gray-200);
        }
        
        .footer {
            background: var(--secondary-gray-900);
            color: var(--text-white);
            padding: var(--spacing-3xl) 0;
        }
        
        .footer a {
            color: var(--primary-blue-300);
            text-decoration: none;
            transition: color var(--transition-normal);
        }
        
        .footer a:hover {
            color: var(--primary-blue-200);
        }
        
        /* Mobile Menu Button */
        .mobile-menu-btn {
            position: fixed;
            top: 1rem;
            left: 1rem;
            z-index: 1060;
            border-radius: 50%;
            width: 50px;
            height: 50px;
            display: flex;
            align-items: center;
            justify-content: center;
            box-shadow: var(--shadow-lg);
        }
        
        .mobile-menu-btn:hover {
            transform: scale(1.1);
        }
        
        /* Mobile Overlay */
        .mobile-overlay {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0, 0, 0, 0.5);
            z-index: 1040;
            display: none;
        }
        
        .mobile-overlay.show {
            display: block;
        }
    </style>
</head>
<body>
    <!-- Mobile Menu Button -->
    <button class="btn btn-primary mobile-menu-btn d-md-none" id="mobileMenuBtn">
        <i class="fas fa-bars"></i>
    </button>
    
    <!-- Mobile Overlay -->
    <div class="mobile-overlay" id="mobileOverlay"></div>

    <div class="container-fluid p-0">
        <div class="row min-vh-100">
            <!-- Sidebar -->
            <div class="col-md-3 col-lg-2 sidebar old-style" id="sidebar">
                <div class="p-4 d-flex flex-column h-100">
                    <div class="text-center mb-5">
                        <div class="d-inline-flex align-items-center gap-3 mb-3">
                            <div class="icon icon-lg">
                                <i class="fas fa-tasks"></i>
                            </div>
                            <h4 class="mb-0 text-white">Todo List</h4>
                        </div>
                        <p class="text-white-50 mb-0">Gérez vos tâches efficacement</p>
                    </div>
                    
                    <div class="text-center mb-4">
                        <div class="icon icon-xl text-white animate-float">
                            <i class="fas fa-clipboard-list"></i>
                        </div>
                        <p class="text-white-50 mb-0">Organisez votre vie</p>
                    </div>
                    
                    <nav class="nav flex-column mt-auto">
                        <a class="nav-link text-white" href="login">
                            <i class="fas fa-sign-in-alt me-3"></i>Se connecter
                        </a>
                        <a class="nav-link text-white" href="register">
                            <i class="fas fa-user-plus me-3"></i>S'inscrire
                        </a>
                        <a class="nav-link text-white" href="list-todo">
                            <i class="fas fa-list me-3"></i>Voir les tâches
                        </a>
                    </nav>
                </div>
            </div>
            
            <!-- Main Content -->
            <div class="col-md-9 col-lg-10 p-0">
                <!-- Hero Section -->
                <div class="hero-section text-white py-5">
                    <div class="floating-shapes">
                        <div class="floating-shape"></div>
                        <div class="floating-shape"></div>
                        <div class="floating-shape"></div>
                    </div>
                    
                    <div class="container position-relative">
                        <div class="row align-items-center min-vh-50">
                            <div class="col-lg-8">
                                <div class="animate-fade-in-left">
                                    <h1 class="display-3 fw-bold mb-4">
                                        <i class="fas fa-rocket me-3 animate-pulse"></i>
                                        Bienvenue sur Todo List
                                    </h1>
                                    <p class="lead mb-4 fs-4 opacity-90">
                                        L'application de gestion de tâches moderne qui vous aide à rester organisé et productif. 
                                        Créez, organisez et suivez vos tâches en toute simplicité.
                                    </p>
                                    <div class="d-flex gap-3 flex-wrap">
                                        <a href="login" class="btn btn-light btn-lg px-5">
                                            <i class="fas fa-sign-in-alt me-2"></i>Se connecter
                                        </a>
                                        <a href="register" class="btn btn-outline-light btn-lg px-5">
                                            <i class="fas fa-user-plus me-2"></i>S'inscrire
                                        </a>
                                    </div>
                                </div>
                            </div>
                            <div class="col-lg-4 text-center">
                                <div class="animate-fade-in-up">
                                    <i class="fas fa-calendar-check" style="font-size: 12rem; opacity: 0.8;" class="animate-float"></i>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                
                <!-- Stats Section -->
                <div class="container">
                    <div class="stats-section">
                        <div class="row">
                            <div class="col-md-3 col-6">
                                <div class="stat-item">
                                    <div class="stat-number">1000+</div>
                                    <p class="text-muted mb-0">Utilisateurs actifs</p>
                                </div>
                            </div>
                            <div class="col-md-3 col-6">
                                <div class="stat-item">
                                    <div class="stat-number">50K+</div>
                                    <p class="text-muted mb-0">Tâches créées</p>
                                </div>
                            </div>
                            <div class="col-md-3 col-6">
                                <div class="stat-item">
                                    <div class="stat-number">95%</div>
                                    <p class="text-muted mb-0">Taux de satisfaction</p>
                                </div>
                            </div>
                            <div class="col-md-3 col-6">
                                <div class="stat-item">
                                    <div class="stat-number">24/7</div>
                                    <p class="text-muted mb-0">Disponibilité</p>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                
                <!-- Features Section -->
                <div class="container py-5">
                    <div class="row">
                        <div class="col-12 text-center mb-5">
                            <h2 class="display-4 fw-bold text-gradient mb-3">Fonctionnalités</h2>
                            <p class="lead text-muted">Découvrez ce que notre application peut faire pour vous</p>
                        </div>
                    </div>
                    
                    <div class="row g-4">
                        <div class="col-md-4">
                            <div class="feature-card animate-fade-in-up">
                                <div class="feature-icon" style="background: linear-gradient(135deg, #3b82f6, #60a5fa); color: white;">
                                    <i class="fas fa-plus"></i>
                                </div>
                                <h5 class="fw-bold mb-3">Création de Tâches</h5>
                                <p class="text-muted">
                                    Ajoutez facilement de nouvelles tâches avec titre, description et date d'échéance. 
                                    Interface intuitive et rapide.
                                </p>
                            </div>
                        </div>
                        
                        <div class="col-md-4">
                            <div class="feature-card animate-fade-in-up" style="animation-delay: 0.2s;">
                                <div class="feature-icon" style="background: linear-gradient(135deg, #10b981, #34d399); color: white;">
                                    <i class="fas fa-check-circle"></i>
                                </div>
                                <h5 class="fw-bold mb-3">Suivi des Progrès</h5>
                                <p class="text-muted">
                                    Marquez vos tâches comme terminées et suivez votre progression en temps réel 
                                    avec des statistiques détaillées.
                                </p>
                            </div>
                        </div>
                        
                        <div class="col-md-4">
                            <div class="feature-card animate-fade-in-up" style="animation-delay: 0.4s;">
                                <div class="feature-icon" style="background: linear-gradient(135deg, #06b6d4, #22d3ee); color: white;">
                                    <i class="fas fa-search"></i>
                                </div>
                                <h5 class="fw-bold mb-3">Recherche & Filtres</h5>
                                <p class="text-muted">
                                    Trouvez rapidement vos tâches grâce aux fonctionnalités de recherche avancée 
                                    et de filtrage intelligent.
                                </p>
                            </div>
                        </div>
                    </div>
                </div>
                
                <!-- CTA Section -->
                <div class="container py-5">
                    <div class="cta-section">
                        <h2 class="display-5 fw-bold mb-4">Prêt à commencer ?</h2>
                        <p class="lead text-muted mb-4">
                            Rejoignez des milliers d'utilisateurs qui organisent déjà leur vie avec Todo List.
                        </p>
                        <div class="d-flex gap-3 justify-content-center flex-wrap">
                            <a href="register" class="btn btn-primary btn-lg px-5">
                                <i class="fas fa-rocket me-2"></i>Commencer maintenant
                            </a>
                            <a href="login" class="btn btn-outline-primary btn-lg px-5">
                                <i class="fas fa-sign-in-alt me-2"></i>J'ai déjà un compte
                            </a>
                        </div>
                    </div>
                </div>
                
                <!-- Footer -->
                <footer class="footer">
                    <div class="container">
                        <div class="row">
                            <div class="col-md-6">
                                <div class="d-flex align-items-center mb-3">
                                    <div class="icon me-3">
                                        <i class="fas fa-tasks"></i>
                                    </div>
                                    <h5 class="mb-0">Todo List</h5>
                                </div>
                                <p class="text-muted mb-0">
                                    Application de gestion de tâches moderne développée avec JSP, Servlets et MySQL. 
                                    Conçue pour la productivité et l'efficacité.
                                </p>
                            </div>
                            <div class="col-md-6 text-md-end">
                                <p class="text-muted mb-0">
                                    <i class="fas fa-code me-2"></i>
                                    Développé avec <i class="fas fa-heart text-danger animate-pulse"></i> en Java
                                </p>
                                <p class="text-muted small mt-2">
                                    © 2024 Todo List. Tous droits réservés.
                                </p>
                            </div>
                        </div>
                    </div>
                </footer>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Animation d'entrée pour les éléments
        document.addEventListener('DOMContentLoaded', function() {
            const observer = new IntersectionObserver((entries) => {
                entries.forEach(entry => {
                    if (entry.isIntersecting) {
                        entry.target.style.opacity = '1';
                        entry.target.style.transform = 'translateY(0)';
                    }
                });
            }, { threshold: 0.1 });

            // Observer les cartes de fonctionnalités
            document.querySelectorAll('.feature-card').forEach(card => {
                card.style.opacity = '0';
                card.style.transform = 'translateY(30px)';
                card.style.transition = 'all 0.6s ease-out';
                observer.observe(card);
            });

            // Animation des statistiques
            const statNumbers = document.querySelectorAll('.stat-number');
            statNumbers.forEach(stat => {
                const finalValue = stat.textContent;
                const isPercentage = finalValue.includes('%');
                const isPlus = finalValue.includes('+');
                const isSlash = finalValue.includes('/');
                
                if (!isPercentage && !isPlus && !isSlash) {
                    const numericValue = parseInt(finalValue.replace(/\D/g, ''));
                    if (!isNaN(numericValue)) {
                        stat.textContent = '0';
                        let current = 0;
                        const increment = numericValue / 50;
                        const timer = setInterval(() => {
                            current += increment;
                            if (current >= numericValue) {
                                stat.textContent = finalValue;
                                clearInterval(timer);
                            } else {
                                stat.textContent = Math.floor(current).toLocaleString();
                            }
                        }, 30);
                    }
                }
            });
        });

        // Effet de parallaxe léger
        window.addEventListener('scroll', function() {
            const scrolled = window.pageYOffset;
            const parallax = document.querySelector('.hero-section');
            if (parallax) {
                const speed = scrolled * 0.5;
                parallax.style.transform = `translateY(${speed}px)`;
            }
        });

        // Mobile menu functionality
        const mobileMenuBtn = document.getElementById('mobileMenuBtn');
        const sidebar = document.getElementById('sidebar');
        const mobileOverlay = document.getElementById('mobileOverlay');

        if (mobileMenuBtn && sidebar && mobileOverlay) {
            mobileMenuBtn.addEventListener('click', function() {
                sidebar.classList.toggle('show');
                mobileOverlay.classList.toggle('show');
                document.body.style.overflow = sidebar.classList.contains('show') ? 'hidden' : 'auto';
            });

            mobileOverlay.addEventListener('click', function() {
                sidebar.classList.remove('show');
                mobileOverlay.classList.remove('show');
                document.body.style.overflow = 'auto';
            });

            // Close menu on window resize
            window.addEventListener('resize', function() {
                if (window.innerWidth >= 768) {
                    sidebar.classList.remove('show');
                    mobileOverlay.classList.remove('show');
                    document.body.style.overflow = 'auto';
                }
            });
        }
    </script>
</body>
</html>
</html>