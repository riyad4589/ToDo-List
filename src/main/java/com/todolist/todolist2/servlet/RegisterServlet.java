package com.todolist.todolist2.servlet;

import com.todolist.todolist2.dao.UserDAO;
import com.todolist.todolist2.model.User;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import java.io.IOException;

/**
 * Servlet pour gérer l'inscription des nouveaux utilisateurs
 */
@WebServlet("/register")
public class RegisterServlet extends HttpServlet {
    
    private UserDAO userDAO;
    
    @Override
    public void init() throws ServletException {
        super.init();
        userDAO = new UserDAO();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // Afficher la page d'inscription
        request.getRequestDispatcher("/register.jsp").forward(request, response);
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");
        String fullname = request.getParameter("fullname");
        
        // Validation des paramètres
        if (username == null || username.trim().isEmpty() ||
            password == null || password.trim().isEmpty() ||
            confirmPassword == null || confirmPassword.trim().isEmpty() ||
            fullname == null || fullname.trim().isEmpty()) {
            
            request.setAttribute("errorMessage", "Veuillez remplir tous les champs");
            request.getRequestDispatcher("/register.jsp").forward(request, response);
            return;
        }
        
        // Validation de la longueur du nom d'utilisateur
        if (username.trim().length() < 3) {
            request.setAttribute("errorMessage", "Le nom d'utilisateur doit contenir au moins 3 caractères");
            request.getRequestDispatcher("/register.jsp").forward(request, response);
            return;
        }
        
        // Validation de la longueur du mot de passe
        if (password.length() < 6) {
            request.setAttribute("errorMessage", "Le mot de passe doit contenir au moins 6 caractères");
            request.getRequestDispatcher("/register.jsp").forward(request, response);
            return;
        }
        
        // Vérification de la correspondance des mots de passe
        if (!password.equals(confirmPassword)) {
            request.setAttribute("errorMessage", "Les mots de passe ne correspondent pas");
            request.getRequestDispatcher("/register.jsp").forward(request, response);
            return;
        }
        
        try {
            // Vérifier si le nom d'utilisateur existe déjà
            if (userDAO.usernameExists(username.trim())) {
                request.setAttribute("errorMessage", "Ce nom d'utilisateur est déjà utilisé");
                request.getRequestDispatcher("/register.jsp").forward(request, response);
                return;
            }
            
            // Créer le nouvel utilisateur
            User newUser = new User(username.trim(), password, fullname.trim());
            
            // Insérer l'utilisateur dans la base de données
            if (userDAO.insertUser(newUser)) {
                request.setAttribute("successMessage", "Inscription réussie ! Vous pouvez maintenant vous connecter.");
                request.getRequestDispatcher("/login.jsp").forward(request, response);
            } else {
                request.setAttribute("errorMessage", "Erreur lors de l'inscription. Veuillez réessayer.");
                request.getRequestDispatcher("/register.jsp").forward(request, response);
            }
            
        } catch (Exception e) {
            System.err.println("Erreur lors de l'inscription: " + e.getMessage());
            request.setAttribute("errorMessage", "Une erreur est survenue lors de l'inscription");
            request.getRequestDispatcher("/register.jsp").forward(request, response);
        }
    }
}
