package com.todolist.todolist2.dao;

import com.todolist.todolist2.model.User;
import com.todolist.todolist2.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 * DAO (Data Access Object) pour gérer les opérations CRUD sur les utilisateurs
 */
public class UserDAO {
    
    // Requêtes SQL
    private static final String INSERT_USER = "INSERT INTO users (username, password, fullname) VALUES (?, ?, ?)";
    private static final String SELECT_USER_BY_ID = "SELECT * FROM users WHERE id = ?";
    private static final String SELECT_USER_BY_USERNAME = "SELECT * FROM users WHERE username = ?";
    private static final String SELECT_ALL_USERS = "SELECT * FROM users";
    private static final String UPDATE_USER = "UPDATE users SET username = ?, password = ?, fullname = ? WHERE id = ?";
    private static final String DELETE_USER = "DELETE FROM users WHERE id = ?";
    private static final String AUTHENTICATE_USER = "SELECT * FROM users WHERE username = ? AND password = ?";
    
    /**
     * Insère un nouvel utilisateur dans la base de données
     * @param user l'utilisateur à insérer
     * @return boolean - true si l'insertion a réussi, false sinon
     */
    public boolean insertUser(User user) {
        try (Connection connection = DBConnection.getConnection();
             PreparedStatement statement = connection.prepareStatement(INSERT_USER, Statement.RETURN_GENERATED_KEYS)) {
            
            statement.setString(1, user.getUsername());
            statement.setString(2, user.getPassword());
            statement.setString(3, user.getFullname());
            
            int affectedRows = statement.executeUpdate();
            
            if (affectedRows > 0) {
                try (ResultSet generatedKeys = statement.getGeneratedKeys()) {
                    if (generatedKeys.next()) {
                        user.setId(generatedKeys.getInt(1));
                    }
                }
                return true;
            }
            
        } catch (SQLException e) {
            System.err.println("Erreur lors de l'insertion de l'utilisateur: " + e.getMessage());
        }
        return false;
    }
    
    /**
     * Récupère un utilisateur par son ID
     * @param id l'identifiant de l'utilisateur
     * @return User - l'utilisateur trouvé ou null
     */
    public User getUserById(int id) {
        try (Connection connection = DBConnection.getConnection();
             PreparedStatement statement = connection.prepareStatement(SELECT_USER_BY_ID)) {
            
            statement.setInt(1, id);
            
            try (ResultSet resultSet = statement.executeQuery()) {
                if (resultSet.next()) {
                    return mapResultSetToUser(resultSet);
                }
            }
            
        } catch (SQLException e) {
            System.err.println("Erreur lors de la récupération de l'utilisateur par ID: " + e.getMessage());
        }
        return null;
    }
    
    /**
     * Récupère un utilisateur par son nom d'utilisateur
     * @param username le nom d'utilisateur
     * @return User - l'utilisateur trouvé ou null
     */
    public User getUserByUsername(String username) {
        try (Connection connection = DBConnection.getConnection();
             PreparedStatement statement = connection.prepareStatement(SELECT_USER_BY_USERNAME)) {
            
            statement.setString(1, username);
            
            try (ResultSet resultSet = statement.executeQuery()) {
                if (resultSet.next()) {
                    return mapResultSetToUser(resultSet);
                }
            }
            
        } catch (SQLException e) {
            System.err.println("Erreur lors de la récupération de l'utilisateur par nom: " + e.getMessage());
        }
        return null;
    }
    
    /**
     * Récupère tous les utilisateurs
     * @return List<User> - liste de tous les utilisateurs
     */
    public List<User> getAllUsers() {
        List<User> users = new ArrayList<>();
        
        try (Connection connection = DBConnection.getConnection();
             PreparedStatement statement = connection.prepareStatement(SELECT_ALL_USERS);
             ResultSet resultSet = statement.executeQuery()) {
            
            while (resultSet.next()) {
                users.add(mapResultSetToUser(resultSet));
            }
            
        } catch (SQLException e) {
            System.err.println("Erreur lors de la récupération de tous les utilisateurs: " + e.getMessage());
        }
        
        return users;
    }
    
    /**
     * Met à jour un utilisateur
     * @param user l'utilisateur à mettre à jour
     * @return boolean - true si la mise à jour a réussi, false sinon
     */
    public boolean updateUser(User user) {
        try (Connection connection = DBConnection.getConnection();
             PreparedStatement statement = connection.prepareStatement(UPDATE_USER)) {
            
            statement.setString(1, user.getUsername());
            statement.setString(2, user.getPassword());
            statement.setString(3, user.getFullname());
            statement.setInt(4, user.getId());
            
            return statement.executeUpdate() > 0;
            
        } catch (SQLException e) {
            System.err.println("Erreur lors de la mise à jour de l'utilisateur: " + e.getMessage());
        }
        return false;
    }
    
    /**
     * Supprime un utilisateur
     * @param id l'identifiant de l'utilisateur à supprimer
     * @return boolean - true si la suppression a réussi, false sinon
     */
    public boolean deleteUser(int id) {
        try (Connection connection = DBConnection.getConnection();
             PreparedStatement statement = connection.prepareStatement(DELETE_USER)) {
            
            statement.setInt(1, id);
            return statement.executeUpdate() > 0;
            
        } catch (SQLException e) {
            System.err.println("Erreur lors de la suppression de l'utilisateur: " + e.getMessage());
        }
        return false;
    }
    
    /**
     * Authentifie un utilisateur avec son nom d'utilisateur et mot de passe
     * @param username le nom d'utilisateur
     * @param password le mot de passe
     * @return User - l'utilisateur authentifié ou null
     */
    public User authenticateUser(String username, String password) {
        try (Connection connection = DBConnection.getConnection();
             PreparedStatement statement = connection.prepareStatement(AUTHENTICATE_USER)) {
            
            statement.setString(1, username);
            statement.setString(2, password);
            
            try (ResultSet resultSet = statement.executeQuery()) {
                if (resultSet.next()) {
                    return mapResultSetToUser(resultSet);
                }
            }
            
        } catch (SQLException e) {
            System.err.println("Erreur lors de l'authentification: " + e.getMessage());
        }
        return null;
    }
    
    /**
     * Vérifie si un nom d'utilisateur existe déjà
     * @param username le nom d'utilisateur à vérifier
     * @return boolean - true si le nom d'utilisateur existe, false sinon
     */
    public boolean usernameExists(String username) {
        return getUserByUsername(username) != null;
    }
    
    /**
     * Mappe un ResultSet vers un objet User
     * @param resultSet le ResultSet à mapper
     * @return User - l'objet User créé
     * @throws SQLException si une erreur SQL survient
     */
    private User mapResultSetToUser(ResultSet resultSet) throws SQLException {
        User user = new User();
        user.setId(resultSet.getInt("id"));
        user.setUsername(resultSet.getString("username"));
        user.setPassword(resultSet.getString("password"));
        user.setFullname(resultSet.getString("fullname"));
        return user;
    }
}
