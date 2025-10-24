package com.todolist.todolist2.servlet;

import com.todolist.todolist2.dao.UserDAO;
import com.todolist.todolist2.model.User;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import java.io.IOException;

/**
 * Servlet pour gérer l'authentification des utilisateurs
 */
@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    
    private UserDAO userDAO;
    
    @Override
    public void init() throws ServletException {
        super.init();
        userDAO = new UserDAO();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // Vérifier si l'utilisateur est déjà connecté
        HttpSession session = request.getSession(false);
        if (session != null && session.getAttribute("user") != null) {
            response.sendRedirect("list-todo");
            return;
        }
        
        // Afficher la page de connexion
        request.getRequestDispatcher("/login.jsp").forward(request, response);
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        
        // Validation des paramètres
        if (username == null || username.trim().isEmpty() || 
            password == null || password.trim().isEmpty()) {
            
            request.setAttribute("errorMessage", "Veuillez remplir tous les champs");
            request.getRequestDispatcher("/login.jsp").forward(request, response);
            return;
        }
        
        try {
            // Authentification de l'utilisateur
            User user = userDAO.authenticateUser(username.trim(), password);
            
            if (user != null) {
                // Connexion réussie - créer une session
                HttpSession session = request.getSession();
                session.setAttribute("user", user);
                session.setAttribute("userId", user.getId());
                session.setAttribute("username", user.getUsername());
                session.setAttribute("fullname", user.getFullname());
                
                // Redirection vers la liste des tâches
                response.sendRedirect("list-todo");
                
            } else {
                // Échec de l'authentification
                request.setAttribute("errorMessage", "Nom d'utilisateur ou mot de passe incorrect");
                request.getRequestDispatcher("/login.jsp").forward(request, response);
            }
            
        } catch (Exception e) {
            System.err.println("Erreur lors de l'authentification: " + e.getMessage());
            request.setAttribute("errorMessage", "Une erreur est survenue lors de la connexion");
            request.getRequestDispatcher("/login.jsp").forward(request, response);
        }
    }
}
