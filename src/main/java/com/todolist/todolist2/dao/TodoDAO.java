package com.todolist.todolist2.dao;

import com.todolist.todolist2.model.Todo;
import com.todolist.todolist2.util.DBConnection;

import java.sql.*;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

/**
 * DAO (Data Access Object) pour gérer les opérations CRUD sur les tâches (todos)
 */
public class TodoDAO {
    
    // Requêtes SQL
    private static final String INSERT_TODO = "INSERT INTO todos (title, description, target_date, is_done, user_id) VALUES (?, ?, ?, ?, ?)";
    private static final String SELECT_TODO_BY_ID = "SELECT * FROM todos WHERE id = ?";
    private static final String SELECT_TODOS_BY_USER = "SELECT * FROM todos WHERE user_id = ? ORDER BY target_date ASC";
    private static final String SELECT_ALL_TODOS = "SELECT * FROM todos ORDER BY target_date ASC";
    private static final String UPDATE_TODO = "UPDATE todos SET title = ?, description = ?, target_date = ?, is_done = ? WHERE id = ?";
    private static final String DELETE_TODO = "DELETE FROM todos WHERE id = ?";
    private static final String SEARCH_TODOS_BY_USER = "SELECT * FROM todos WHERE user_id = ? AND (title LIKE ? OR description LIKE ?) ORDER BY target_date ASC";
    private static final String SELECT_TODOS_BY_STATUS = "SELECT * FROM todos WHERE user_id = ? AND is_done = ? ORDER BY target_date ASC";
    
    /**
     * Insère une nouvelle tâche dans la base de données
     * @param todo la tâche à insérer
     * @return boolean - true si l'insertion a réussi, false sinon
     */
    public boolean insertTodo(Todo todo) {
        try (Connection connection = DBConnection.getConnection();
             PreparedStatement statement = connection.prepareStatement(INSERT_TODO, Statement.RETURN_GENERATED_KEYS)) {
            
            statement.setString(1, todo.getTitle());
            statement.setString(2, todo.getDescription());
            statement.setTimestamp(3, Timestamp.valueOf(todo.getTargetDate()));
            statement.setBoolean(4, todo.isDone());
            statement.setInt(5, todo.getUserId());
            
            int affectedRows = statement.executeUpdate();
            
            if (affectedRows > 0) {
                try (ResultSet generatedKeys = statement.getGeneratedKeys()) {
                    if (generatedKeys.next()) {
                        todo.setId(generatedKeys.getInt(1));
                    }
                }
                return true;
            }
            
        } catch (SQLException e) {
            System.err.println("Erreur lors de l'insertion de la tâche: " + e.getMessage());
        }
        return false;
    }
    
    /**
     * Récupère une tâche par son ID
     * @param id l'identifiant de la tâche
     * @return Todo - la tâche trouvée ou null
     */
    public Todo getTodoById(int id) {
        try (Connection connection = DBConnection.getConnection();
             PreparedStatement statement = connection.prepareStatement(SELECT_TODO_BY_ID)) {
            
            statement.setInt(1, id);
            
            try (ResultSet resultSet = statement.executeQuery()) {
                if (resultSet.next()) {
                    return mapResultSetToTodo(resultSet);
                }
            }
            
        } catch (SQLException e) {
            System.err.println("Erreur lors de la récupération de la tâche par ID: " + e.getMessage());
        }
        return null;
    }
    
    /**
     * Récupère toutes les tâches d'un utilisateur
     * @param userId l'identifiant de l'utilisateur
     * @return List<Todo> - liste des tâches de l'utilisateur
     */
    public List<Todo> getTodosByUser(int userId) {
        List<Todo> todos = new ArrayList<>();
        
        try (Connection connection = DBConnection.getConnection();
             PreparedStatement statement = connection.prepareStatement(SELECT_TODOS_BY_USER)) {
            
            statement.setInt(1, userId);
            
            try (ResultSet resultSet = statement.executeQuery()) {
                while (resultSet.next()) {
                    todos.add(mapResultSetToTodo(resultSet));
                }
            }
            
        } catch (SQLException e) {
            System.err.println("Erreur lors de la récupération des tâches par utilisateur: " + e.getMessage());
        }
        
        return todos;
    }
    
    /**
     * Récupère toutes les tâches
     * @return List<Todo> - liste de toutes les tâches
     */
    public List<Todo> getAllTodos() {
        List<Todo> todos = new ArrayList<>();
        
        try (Connection connection = DBConnection.getConnection();
             PreparedStatement statement = connection.prepareStatement(SELECT_ALL_TODOS);
             ResultSet resultSet = statement.executeQuery()) {
            
            while (resultSet.next()) {
                todos.add(mapResultSetToTodo(resultSet));
            }
            
        } catch (SQLException e) {
            System.err.println("Erreur lors de la récupération de toutes les tâches: " + e.getMessage());
        }
        
        return todos;
    }
    
    /**
     * Met à jour une tâche
     * @param todo la tâche à mettre à jour
     * @return boolean - true si la mise à jour a réussi, false sinon
     */
    public boolean updateTodo(Todo todo) {
        try (Connection connection = DBConnection.getConnection();
             PreparedStatement statement = connection.prepareStatement(UPDATE_TODO)) {
            
            statement.setString(1, todo.getTitle());
            statement.setString(2, todo.getDescription());
            statement.setTimestamp(3, Timestamp.valueOf(todo.getTargetDate()));
            statement.setBoolean(4, todo.isDone());
            statement.setInt(5, todo.getId());
            
            return statement.executeUpdate() > 0;
            
        } catch (SQLException e) {
            System.err.println("Erreur lors de la mise à jour de la tâche: " + e.getMessage());
        }
        return false;
    }
    
    /**
     * Supprime une tâche
     * @param id l'identifiant de la tâche à supprimer
     * @return boolean - true si la suppression a réussi, false sinon
     */
    public boolean deleteTodo(int id) {
        try (Connection connection = DBConnection.getConnection();
             PreparedStatement statement = connection.prepareStatement(DELETE_TODO)) {
            
            statement.setInt(1, id);
            return statement.executeUpdate() > 0;
            
        } catch (SQLException e) {
            System.err.println("Erreur lors de la suppression de la tâche: " + e.getMessage());
        }
        return false;
    }
    
    /**
     * Recherche des tâches par mot-clé pour un utilisateur
     * @param userId l'identifiant de l'utilisateur
     * @param keyword le mot-clé de recherche
     * @return List<Todo> - liste des tâches correspondantes
     */
    public List<Todo> searchTodosByUser(int userId, String keyword) {
        List<Todo> todos = new ArrayList<>();
        
        try (Connection connection = DBConnection.getConnection();
             PreparedStatement statement = connection.prepareStatement(SEARCH_TODOS_BY_USER)) {
            
            String searchPattern = "%" + keyword + "%";
            statement.setInt(1, userId);
            statement.setString(2, searchPattern);
            statement.setString(3, searchPattern);
            
            try (ResultSet resultSet = statement.executeQuery()) {
                while (resultSet.next()) {
                    todos.add(mapResultSetToTodo(resultSet));
                }
            }
            
        } catch (SQLException e) {
            System.err.println("Erreur lors de la recherche de tâches: " + e.getMessage());
        }
        
        return todos;
    }
    
    /**
     * Récupère les tâches d'un utilisateur selon leur statut
     * @param userId l'identifiant de l'utilisateur
     * @param isDone le statut des tâches (true = terminées, false = en cours)
     * @return List<Todo> - liste des tâches selon le statut
     */
    public List<Todo> getTodosByStatus(int userId, boolean isDone) {
        List<Todo> todos = new ArrayList<>();
        
        try (Connection connection = DBConnection.getConnection();
             PreparedStatement statement = connection.prepareStatement(SELECT_TODOS_BY_STATUS)) {
            
            statement.setInt(1, userId);
            statement.setBoolean(2, isDone);
            
            try (ResultSet resultSet = statement.executeQuery()) {
                while (resultSet.next()) {
                    todos.add(mapResultSetToTodo(resultSet));
                }
            }
            
        } catch (SQLException e) {
            System.err.println("Erreur lors de la récupération des tâches par statut: " + e.getMessage());
        }
        
        return todos;
    }
    
    /**
     * Mappe un ResultSet vers un objet Todo
     * @param resultSet le ResultSet à mapper
     * @return Todo - l'objet Todo créé
     * @throws SQLException si une erreur SQL survient
     */
    private Todo mapResultSetToTodo(ResultSet resultSet) throws SQLException {
        Todo todo = new Todo();
        todo.setId(resultSet.getInt("id"));
        todo.setTitle(resultSet.getString("title"));
        todo.setDescription(resultSet.getString("description"));
        
        Timestamp timestamp = resultSet.getTimestamp("target_date");
        if (timestamp != null) {
            todo.setTargetDate(timestamp.toLocalDateTime());
        }
        
        todo.setDone(resultSet.getBoolean("is_done"));
        todo.setUserId(resultSet.getInt("user_id"));
        
        return todo;
    }
}
