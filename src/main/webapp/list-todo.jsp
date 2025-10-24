<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Mes Tâches - Todo List</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link href="css/modern-theme.css" rel="stylesheet">
    <style>
        /* Styles spécifiques à la page de liste des tâches */
        
        * {
            font-family: 'Inter', sans-serif;
        }
        
        body {
            background: linear-gradient(135deg, #f8fafc 0%, #e2e8f0 100%);
            min-height: 100vh;
        }
        
        .sidebar {
            background: linear-gradient(180deg, var(--bg-primary) 0%, var(--bg-secondary) 100%);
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
        
        .content-area {
            background: rgba(255, 255, 255, 0.6);
            backdrop-filter: blur(10px);
            border-radius: 16px;
            margin: 0;
            padding: 24px;
            box-shadow: var(--shadow-sm);
        }
        
        .stat-card {
            background: linear-gradient(135deg, #ffffff 0%, #f8fafc 100%);
            border: 1px solid var(--secondary-gray-200);
            border-radius: 12px;
            transition: all 0.3s ease;
            box-shadow: var(--shadow-sm);
        }
        
        .stat-card:hover {
            transform: translateY(-2px);
            box-shadow: var(--shadow-md);
        }
        
        .todo-card {
            background: linear-gradient(135deg, #ffffff 0%, #f8fafc 100%);
            border: 1px solid var(--secondary-gray-200);
            border-radius: 16px;
            transition: all 0.3s ease;
            box-shadow: var(--shadow-sm);
            overflow: hidden;
        }
        
        .todo-card:hover {
            transform: translateY(-4px);
            box-shadow: var(--shadow-xl);
            border-color: var(--primary-blue-light);
        }
        
        
        .todo-card.completed {
            background: linear-gradient(135deg, #f0fdf4 0%, #dcfce7 100%);
            border-color: var(--success-color);
        }
        
        .todo-card.pending {
            background: linear-gradient(135deg, #fffbeb 0%, #fef3c7 100%);
            border-color: var(--warning-color);
        }
        
        .btn-modern {
            border-radius: 8px;
            font-weight: 500;
            transition: all 0.3s ease;
            border: none;
            box-shadow: var(--shadow-sm);
        }
        
        .btn-modern:hover {
            transform: translateY(-1px);
            box-shadow: var(--shadow-md);
        }
        
        /* Styles pour les boutons d'action dans les cartes */
        .todo-card .btn {
            font-size: 0.8rem;
            padding: 0.4rem 0.8rem;
            transition: all 0.2s ease;
        }
        
        .todo-card .btn:hover {
            transform: translateY(-1px);
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }
        
        .todo-card .btn-outline-primary:hover {
            background-color: var(--primary-blue);
            border-color: var(--primary-blue);
        }
        
        .todo-card .btn-outline-success:hover {
            background-color: var(--success-color);
            border-color: var(--success-color);
        }
        
        .todo-card .btn-outline-warning:hover {
            background-color: var(--warning-color);
            border-color: var(--warning-color);
        }
        
        .todo-card .btn-outline-danger:hover {
            background-color: var(--danger-color);
            border-color: var(--danger-color);
        }
        
        .search-bar {
            background: rgba(255, 255, 255, 0.8);
            border: 1px solid var(--secondary-gray-200);
            border-radius: 12px;
            backdrop-filter: blur(10px);
        }
        
        .filter-btn {
            border-radius: 8px;
            font-weight: 500;
            transition: all 0.3s ease;
        }
        
        .filter-btn.active {
            background: var(--primary-blue);
            color: white;
            box-shadow: var(--shadow-sm);
        }
        
        /* Styles spécifiques pour les boutons de filtre */
        .filter-btn {
            background: var(--secondary-gray-50);
            color: var(--text-secondary);
            border: 1px solid var(--secondary-gray-200);
        }
        
        .filter-btn:hover {
            background: var(--secondary-gray-100);
            color: var(--text-primary);
        }
        
        .filter-btn.active {
            background: var(--primary-blue);
            color: white;
            border-color: var(--primary-blue);
        }
        
        
        .empty-state {
            background: linear-gradient(135deg, #ffffff 0%, #f8fafc 100%);
            border-radius: 16px;
            border: 2px dashed var(--secondary-gray-200);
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
        
        .badge-modern {
            border-radius: 20px;
            padding: 6px 12px;
            font-weight: 500;
            font-size: 0.75rem;
        }
        
        .dropdown-menu {
            border-radius: 12px;
            border: 1px solid var(--secondary-gray-200);
            box-shadow: var(--shadow-xl);
            z-index: 1000;
            position: absolute;
            top: 100%;
            left: 0;
            min-width: 160px;
            background: var(--bg-primary);
            display: none;
            opacity: 0;
            visibility: hidden;
            transform: translateY(-10px);
            transition: all 0.3s ease;
        }
        
        .dropdown-menu.show {
            display: block;
            opacity: 1;
            visibility: visible;
            transform: translateY(0);
        }
        
        .dropdown-item {
            border-radius: 8px;
            margin: 2px 8px;
            transition: all 0.3s ease;
        }
        
        .dropdown-item:hover {
            background: var(--secondary-gray-50);
            transform: translateX(4px);
        }
        
        .dropdown-toggle::after {
            display: none;
        }
        
        .dropdown {
            position: relative;
        }
        
        .dropdown-toggle {
            background: var(--bg-primary);
            border: 1px solid var(--secondary-gray-200);
            color: var(--text-secondary);
            transition: all var(--transition-normal);
        }
        
        .dropdown-toggle:hover {
            background: var(--secondary-gray-50);
            border-color: var(--primary-blue);
            color: var(--primary-blue);
        }
        
        .dropdown-toggle:focus {
            box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.1);
            border-color: var(--primary-blue);
        }
        
    </style>
</head>
<body>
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
                        <a class="nav-link active" href="list-todo">
                            <i class="fas fa-tasks me-3"></i>Mes Tâches
                        </a>
                        <a class="nav-link" href="todo?action=new">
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
                                <i class="fas fa-check-square me-3 text-primary"></i>
                                Mes Tâches
                            </h2>
                            <p class="text-muted mb-0">Gérez vos tâches et restez organisé</p>
                        </div>
                        <a href="todo?action=new" class="btn btn-primary btn-modern px-4 py-2">
                            <i class="fas fa-plus-circle me-2"></i>Nouvelle Tâche
                        </a>
                    </div>
                </div>
                
                <!-- Content -->
                <div class="content-area">
                    <!-- Search and Filter Bar -->
                    <div class="row mb-5">
                        <div class="col-md-6">
                            <form action="todo" method="get" class="d-flex search-bar p-3">
                                <input type="hidden" name="action" value="search">
                                <input type="text" class="form-control border-0 bg-transparent me-3" name="keyword" 
                                       placeholder="🔍 Rechercher une tâche..." 
                                       value="${searchKeyword}"
                                       style="box-shadow: none; outline: none;">
                                <button type="submit" class="btn btn-primary btn-modern">
                                    <i class="fas fa-search-plus me-2"></i>Rechercher
                                </button>
                            </form>
                        </div>
                        <div class="col-md-6">
                            <div class="btn-group w-100" role="group">
                                <a href="list-todo" class="btn filter-btn ${empty filterStatus ? 'active' : ''}">
                                    <i class="fas fa-th-list me-2"></i>Toutes
                                </a>
                                <a href="todo?action=filter&status=pending" 
                                   class="btn filter-btn ${filterStatus == 'pending' ? 'active' : ''}">
                                    <i class="fas fa-hourglass-half me-2"></i>En cours
                                </a>
                                <a href="todo?action=filter&status=completed" 
                                   class="btn filter-btn ${filterStatus == 'completed' ? 'active' : ''}">
                                    <i class="fas fa-check-double me-2"></i>Terminées
                                </a>
                            </div>
                        </div>
                    </div>

                    <!-- Statistics -->
                    <c:set var="totalTodos" value="${todos.size()}" />
                    <c:set var="completedTodos" value="0" />
                    <c:forEach var="todo" items="${todos}">
                        <c:if test="${todo.done}">
                            <c:set var="completedTodos" value="${completedTodos + 1}" />
                        </c:if>
                    </c:forEach>
                    <c:set var="pendingTodos" value="${totalTodos - completedTodos}" />
                    
                    <div class="row mb-5">
                        <div class="col-md-3 mb-3">
                            <div class="stat-card p-4 text-center">
                                <div class="mb-3">
                                    <div class="d-inline-flex align-items-center justify-content-center" 
                                         style="width: 60px; height: 60px; background: linear-gradient(135deg, var(--primary-blue), var(--primary-blue-light)); border-radius: 50%;">
                                        <i class="fas fa-clipboard-list fa-2x text-white"></i>
                                    </div>
                                </div>
                                <h3 class="fw-bold mb-1" style="color: var(--text-primary);"><c:out value="${totalTodos}" /></h3>
                                <p class="text-muted mb-0 fw-medium">Total des tâches</p>
                            </div>
                        </div>
                        <div class="col-md-3 mb-3">
                            <div class="stat-card p-4 text-center">
                                <div class="mb-3">
                                    <div class="d-inline-flex align-items-center justify-content-center" 
                                         style="width: 60px; height: 60px; background: linear-gradient(135deg, var(--warning-color), #fbbf24); border-radius: 50%;">
                                        <i class="fas fa-hourglass-start fa-2x text-white"></i>
                                    </div>
                                </div>
                                <h3 class="fw-bold mb-1" style="color: var(--text-primary);"><c:out value="${pendingTodos}" /></h3>
                                <p class="text-muted mb-0 fw-medium">En cours</p>
                            </div>
                        </div>
                        <div class="col-md-3 mb-3">
                            <div class="stat-card p-4 text-center">
                                <div class="mb-3">
                                    <div class="d-inline-flex align-items-center justify-content-center" 
                                         style="width: 60px; height: 60px; background: linear-gradient(135deg, var(--success-color), #34d399); border-radius: 50%;">
                                        <i class="fas fa-check-circle fa-2x text-white"></i>
                                    </div>
                                </div>
                                <h3 class="fw-bold mb-1" style="color: var(--text-primary);"><c:out value="${completedTodos}" /></h3>
                                <p class="text-muted mb-0 fw-medium">Terminées</p>
                            </div>
                        </div>
                        <div class="col-md-3 mb-3">
                            <div class="stat-card p-4 text-center">
                                <div class="mb-3">
                                    <div class="d-inline-flex align-items-center justify-content-center" 
                                         style="width: 60px; height: 60px; background: linear-gradient(135deg, #8b5cf6, #a78bfa); border-radius: 50%;">
                                        <i class="fas fa-chart-pie fa-2x text-white"></i>
                                    </div>
                                </div>
                                <h3 class="fw-bold mb-1" style="color: var(--text-primary);">
                                    <c:choose>
                                        <c:when test="${totalTodos > 0}">
                                            <fmt:formatNumber value="${(completedTodos / totalTodos) * 100}" 
                                                            maxFractionDigits="0" />%
                                        </c:when>
                                        <c:otherwise>0%</c:otherwise>
                                    </c:choose>
                                </h3>
                                <p class="text-muted mb-0 fw-medium">Progression</p>
                            </div>
                        </div>
                    </div>

                    <!-- Todo List -->
                    <c:choose>
                        <c:when test="${empty todos}">
                            <div class="empty-state text-center py-5">
                                <div class="mb-4">
                                    <div class="d-inline-flex align-items-center justify-content-center" 
                                         style="width: 120px; height: 120px; background: linear-gradient(135deg, var(--secondary-gray-50), #e2e8f0); border-radius: 50%;">
                                        <i class="fas fa-clipboard fa-4x text-muted"></i>
                                    </div>
                                </div>
                                <h3 class="fw-bold mb-3" style="color: var(--text-primary);">Aucune tâche trouvée</h3>
                                <p class="text-muted mb-4 fs-5">
                                    <c:choose>
                                        <c:when test="${not empty searchKeyword}">
                                            Aucune tâche ne correspond à votre recherche "<c:out value="${searchKeyword}" />"
                                        </c:when>
                                        <c:when test="${not empty filterStatus}">
                                            Aucune tâche <c:out value="${filterStatus == 'completed' ? 'terminée' : 'en cours'}" />
                                        </c:when>
                                        <c:otherwise>
                                            Commencez par créer votre première tâche !
                                        </c:otherwise>
                                    </c:choose>
                                </p>
                                <a href="todo?action=new" class="btn btn-primary btn-modern btn-lg px-4 py-3">
                                    <i class="fas fa-plus-circle me-2"></i>Créer une tâche
                                </a>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <div class="row">
                                <c:forEach var="todo" items="${todos}">
                                    <div class="col-md-6 col-lg-4 mb-4">
                                        <div class="todo-card h-100 ${todo.done ? 'completed' : 'pending'}">
                                            <div class="card-body p-4">
                                                <div class="mb-3">
                                                    <h5 class="card-title fw-bold mb-3 ${todo.done ? 'text-decoration-line-through text-muted' : ''}" 
                                                        style="color: var(--text-primary);">
                                                        <c:out value="${todo.title}" />
                                                    </h5>
                                                    
                                                    <!-- Boutons d'action -->
                                                    <div class="d-flex gap-2 flex-wrap">
                                                        <a href="todo?action=edit&id=${todo.id}" 
                                                           class="btn btn-sm btn-outline-primary"
                                                           style="border-radius: 6px;">
                                                            <i class="fas fa-edit me-1"></i>
                                                        </a>
                                                        <a href="todo?action=delete&id=${todo.id}"
                                                           class="btn btn-sm btn-outline-danger"
                                                           style="border-radius: 6px;"
                                                           onclick="return confirm('Êtes-vous sûr de vouloir supprimer cette tâche ?')">
                                                            <i class="fas fa-trash-alt me-1"></i>
                                                        </a>
                                                        <a href="todo?action=toggle&id=${todo.id}" 
                                                           class="btn btn-sm btn-outline-${todo.done ? 'warning' : 'success'}"
                                                           style="border-radius: 6px;">
                                                            <i class="fas fa-${todo.done ? 'undo-alt' : 'check-circle'} me-1"></i>
                                                            <c:out value="${todo.done ? 'En cours' : 'Terminé'}" />
                                                        </a>

                                                    </div>
                                                </div>
                                                
                                                <c:if test="${not empty todo.description}">
                                                    <p class="card-text text-muted mb-3" style="line-height: 1.5;">
                                                        <c:out value="${todo.description}" />
                                                    </p>
                                                </c:if>
                                                
                                                <div class="d-flex justify-content-between align-items-center">
                                                    <div class="d-flex align-items-center">
                                                        <i class="fas fa-calendar-day me-2 text-muted"></i>
                                                        <small class="text-muted fw-medium">
                                                            <fmt:formatDate value="${todo.targetDateAsDate}" pattern="dd/MM/yyyy" />
                                                        </small>
                                                    </div>
                                                    <span class="badge badge-modern ${todo.done ? 'bg-success' : 'bg-warning'}">
                                                        <c:out value="${todo.statusText}" />
                                                    </span>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </c:forEach>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Animation d'entrée pour les cartes
        document.addEventListener('DOMContentLoaded', function() {
            
            // Animation d'entrée pour les cartes
            const cards = document.querySelectorAll('.todo-card, .stat-card');
            cards.forEach((card, index) => {
                card.style.opacity = '0';
                card.style.transform = 'translateY(20px)';
                setTimeout(() => {
                    card.style.transition = 'all 0.5s ease';
                    card.style.opacity = '1';
                    card.style.transform = 'translateY(0)';
                }, index * 100);
            });
        });

        // Animation pour les boutons de filtre
        document.querySelectorAll('.filter-btn').forEach(btn => {
            btn.addEventListener('click', function() {
                // Retirer la classe active de tous les boutons
                document.querySelectorAll('.filter-btn').forEach(b => b.classList.remove('active'));
                // Ajouter la classe active au bouton cliqué
                this.classList.add('active');
            });
        });

        // Animation pour les cartes de tâches
        document.querySelectorAll('.todo-card').forEach(card => {
            card.addEventListener('mouseenter', function() {
                this.style.transform = 'translateY(-8px) scale(1.02)';
            });
            
            card.addEventListener('mouseleave', function() {
                this.style.transform = 'translateY(0) scale(1)';
            });
        });

    </script>
</body>
</html>
