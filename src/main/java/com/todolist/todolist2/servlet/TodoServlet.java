package com.todolist.todolist2.servlet;

import com.todolist.todolist2.dao.TodoDAO;
import com.todolist.todolist2.model.Todo;
import com.todolist.todolist2.model.User;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import java.io.IOException;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.List;

/**
 * Servlet pour gérer les opérations CRUD sur les tâches
 */
@WebServlet({"/todo", "/list-todo"})
public class TodoServlet extends HttpServlet {
    
    private TodoDAO todoDAO;
    
    @Override
    public void init() throws ServletException {
        super.init();
        todoDAO = new TodoDAO();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // Vérifier l'authentification
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login");
            return;
        }
        
        User user = (User) session.getAttribute("user");
        String action = request.getParameter("action");
        
        try {
            switch (action != null ? action : "list") {
                case "new":
                    showTodoForm(request, response, null);
                    break;
                case "edit":
                    showEditForm(request, response, user);
                    break;
                case "delete":
                    deleteTodo(request, response, user);
                    break;
                case "toggle":
                    toggleTodoStatus(request, response, user);
                    break;
                case "search":
                    searchTodos(request, response, user);
                    break;
                case "filter":
                    filterTodos(request, response, user);
                    break;
                default:
                    listTodos(request, response, user);
                    break;
            }
        } catch (Exception e) {
            System.err.println("Erreur dans TodoServlet: " + e.getMessage());
            request.setAttribute("errorMessage", "Une erreur est survenue");
            request.getRequestDispatcher("/error.jsp").forward(request, response);
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // Vérifier l'authentification
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login");
            return;
        }
        
        User user = (User) session.getAttribute("user");
        String action = request.getParameter("action");
        
        try {
            switch (action != null ? action : "save") {
                case "save":
                    saveTodo(request, response, user);
                    break;
                default:
                    listTodos(request, response, user);
                    break;
            }
        } catch (Exception e) {
            System.err.println("Erreur dans TodoServlet POST: " + e.getMessage());
            request.setAttribute("errorMessage", "Une erreur est survenue");
            request.getRequestDispatcher("/error.jsp").forward(request, response);
        }
    }
    
    /**
     * Affiche la liste des tâches
     */
    private void listTodos(HttpServletRequest request, HttpServletResponse response, User user) 
            throws ServletException, IOException {
        
        List<Todo> todos = todoDAO.getTodosByUser(user.getId());
        request.setAttribute("todos", todos);
        request.getRequestDispatcher("/list-todo.jsp").forward(request, response);
    }
    
    /**
     * Affiche le formulaire d'ajout/modification de tâche
     */
    private void showTodoForm(HttpServletRequest request, HttpServletResponse response, Todo todo) 
            throws ServletException, IOException {
        
        request.setAttribute("todo", todo);
        request.getRequestDispatcher("/todo-form.jsp").forward(request, response);
    }
    
    /**
     * Affiche le formulaire de modification
     */
    private void showEditForm(HttpServletRequest request, HttpServletResponse response, User user) 
            throws ServletException, IOException {
        
        String idParam = request.getParameter("id");
        if (idParam == null || idParam.trim().isEmpty()) {
            response.sendRedirect("list-todo");
            return;
        }
        
        try {
            int id = Integer.parseInt(idParam);
            Todo todo = todoDAO.getTodoById(id);
            
            if (todo == null || todo.getUserId() != user.getId()) {
                request.setAttribute("errorMessage", "Tâche non trouvée");
                request.getRequestDispatcher("/error.jsp").forward(request, response);
                return;
            }
            
            showTodoForm(request, response, todo);
            
        } catch (NumberFormatException e) {
            request.setAttribute("errorMessage", "ID de tâche invalide");
            request.getRequestDispatcher("/error.jsp").forward(request, response);
        }
    }
    
    /**
     * Sauvegarde une tâche (ajout ou modification)
     */
    private void saveTodo(HttpServletRequest request, HttpServletResponse response, User user) 
            throws ServletException, IOException {
        
        String title = request.getParameter("title");
        String description = request.getParameter("description");
        String targetDateStr = request.getParameter("targetDate");
        String idParam = request.getParameter("id");
        
        // Validation des paramètres
        if (title == null || title.trim().isEmpty()) {
            request.setAttribute("errorMessage", "Le titre est obligatoire");
            request.getRequestDispatcher("/todo-form.jsp").forward(request, response);
            return;
        }
        
        LocalDateTime targetDate;
        try {
            if (targetDateStr != null && !targetDateStr.trim().isEmpty()) {
                // Parser la date au format yyyy-MM-dd et ajouter l'heure à 23:59
                LocalDate date = LocalDate.parse(targetDateStr);
                targetDate = date.atTime(23, 59); // Fin de journée
            } else {
                targetDate = LocalDateTime.now().plusDays(1); // Date par défaut : demain
            }
        } catch (Exception e) {
            request.setAttribute("errorMessage", "Format de date invalide");
            request.getRequestDispatcher("/todo-form.jsp").forward(request, response);
            return;
        }
        
        boolean success = false;
        
        if (idParam != null && !idParam.trim().isEmpty()) {
            // Modification d'une tâche existante
            try {
                int id = Integer.parseInt(idParam);
                Todo existingTodo = todoDAO.getTodoById(id);
                
                if (existingTodo != null && existingTodo.getUserId() == user.getId()) {
                    existingTodo.setTitle(title.trim());
                    existingTodo.setDescription(description != null ? description.trim() : "");
                    existingTodo.setTargetDate(targetDate);
                    success = todoDAO.updateTodo(existingTodo);
                }
            } catch (NumberFormatException e) {
                request.setAttribute("errorMessage", "ID de tâche invalide");
                request.getRequestDispatcher("/todo-form.jsp").forward(request, response);
                return;
            }
        } else {
            // Création d'une nouvelle tâche
            Todo newTodo = new Todo(title.trim(), 
                                  description != null ? description.trim() : "", 
                                  targetDate, 
                                  user.getId());
            success = todoDAO.insertTodo(newTodo);
        }
        
        if (success) {
            response.sendRedirect("list-todo");
        } else {
            request.setAttribute("errorMessage", "Erreur lors de la sauvegarde de la tâche");
            request.getRequestDispatcher("/todo-form.jsp").forward(request, response);
        }
    }
    
    /**
     * Supprime une tâche
     */
    private void deleteTodo(HttpServletRequest request, HttpServletResponse response, User user) 
            throws ServletException, IOException {
        
        String idParam = request.getParameter("id");
        if (idParam == null || idParam.trim().isEmpty()) {
            response.sendRedirect("list-todo");
            return;
        }
        
        try {
            int id = Integer.parseInt(idParam);
            Todo todo = todoDAO.getTodoById(id);
            
            if (todo != null && todo.getUserId() == user.getId()) {
                todoDAO.deleteTodo(id);
            }
            
        } catch (NumberFormatException e) {
            // Ignorer les erreurs de format
        }
        
        response.sendRedirect("list-todo");
    }
    
    /**
     * Bascule le statut d'une tâche (terminée/non terminée)
     */
    private void toggleTodoStatus(HttpServletRequest request, HttpServletResponse response, User user) 
            throws ServletException, IOException {
        
        String idParam = request.getParameter("id");
        if (idParam == null || idParam.trim().isEmpty()) {
            response.sendRedirect("list-todo");
            return;
        }
        
        try {
            int id = Integer.parseInt(idParam);
            Todo todo = todoDAO.getTodoById(id);
            
            if (todo != null && todo.getUserId() == user.getId()) {
                todo.setDone(!todo.isDone());
                todoDAO.updateTodo(todo);
            }
            
        } catch (NumberFormatException e) {
            // Ignorer les erreurs de format
        }
        
        response.sendRedirect("list-todo");
    }
    
    /**
     * Recherche des tâches
     */
    private void searchTodos(HttpServletRequest request, HttpServletResponse response, User user) 
            throws ServletException, IOException {
        
        String keyword = request.getParameter("keyword");
        List<Todo> todos;
        
        if (keyword != null && !keyword.trim().isEmpty()) {
            todos = todoDAO.searchTodosByUser(user.getId(), keyword.trim());
            request.setAttribute("searchKeyword", keyword.trim());
        } else {
            todos = todoDAO.getTodosByUser(user.getId());
        }
        
        request.setAttribute("todos", todos);
        request.getRequestDispatcher("/list-todo.jsp").forward(request, response);
    }
    
    /**
     * Filtre les tâches par statut
     */
    private void filterTodos(HttpServletRequest request, HttpServletResponse response, User user) 
            throws ServletException, IOException {
        
        String status = request.getParameter("status");
        List<Todo> todos;
        
        if ("completed".equals(status)) {
            todos = todoDAO.getTodosByStatus(user.getId(), true);
        } else if ("pending".equals(status)) {
            todos = todoDAO.getTodosByStatus(user.getId(), false);
        } else {
            todos = todoDAO.getTodosByUser(user.getId());
        }
        
        request.setAttribute("todos", todos);
        request.setAttribute("filterStatus", status);
        request.getRequestDispatcher("/list-todo.jsp").forward(request, response);
    }
}
