package com.todolist.todolist2;

import com.todolist.todolist2.util.DBConnection;
import com.todolist.todolist2.dao.UserDAO;
import com.todolist.todolist2.model.User;

import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;

/**
 * Classe de test pour vérifier la connexion à la base de données
 */
public class TestDatabaseConnection {
    
    public static void main(String[] args) {
        System.out.println("=== Test de connexion à la base de données ===");
        
        try {
            // Test de connexion
            Connection connection = DBConnection.getConnection();
            if (connection != null && !connection.isClosed()) {
                System.out.println("✓ Connexion à la base de données réussie");
                
                // Test de lecture des utilisateurs
                Statement statement = connection.createStatement();
                ResultSet resultSet = statement.executeQuery("SELECT COUNT(*) as count FROM users");
                
                if (resultSet.next()) {
                    int userCount = resultSet.getInt("count");
                    System.out.println("✓ Nombre d'utilisateurs dans la base: " + userCount);
                    
                    if (userCount > 0) {
                        System.out.println("✓ Des utilisateurs existent dans la base de données");
                        
                        // Test d'authentification
                        UserDAO userDAO = new UserDAO();
                        User user = userDAO.authenticateUser("admin", "admin123");
                        if (user != null) {
                            System.out.println("✓ Authentification réussie pour admin/admin123");
                            System.out.println("  - ID: " + user.getId());
                            System.out.println("  - Username: " + user.getUsername());
                            System.out.println("  - Fullname: " + user.getFullname());
                        } else {
                            System.out.println("✗ Échec de l'authentification pour admin/admin123");
                        }
                    } else {
                        System.out.println("✗ Aucun utilisateur trouvé dans la base de données");
                    }
                } else {
                    System.out.println("✗ Impossible de lire les données de la base");
                }
                
                resultSet.close();
                statement.close();
                
            } else {
                System.out.println("✗ Échec de la connexion à la base de données");
            }
            
        } catch (Exception e) {
            System.err.println("✗ Erreur lors du test: " + e.getMessage());
            e.printStackTrace();
        }
        
        System.out.println("=== Fin du test ===");
    }
}
