package com.todolist.todolist2.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.sql.Statement;

/**
 * Classe utilitaire pour gérer la connexion à la base de données MySQL
 * Améliorée avec gestion des transactions et auto-commit
 */
public class DBConnection {
    
    // Configuration de la base de données
    private static final String DB_URL = "jdbc:mysql://localhost:3306/todo_app?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true&autoReconnect=true";
    private static final String DB_USERNAME = "root";
    private static final String DB_PASSWORD = "root"; // À modifier selon votre configuration
    
    // Suppression du pattern Singleton problématique
    // private static Connection connection = null;
    
    /**
     * Méthode privée pour empêcher l'instanciation directe
     */
    private DBConnection() {
    }
    
    /**
     * Obtient une nouvelle connexion à la base de données
     * @return Connection - Connexion à la base de données
     * @throws SQLException si une erreur de connexion survient
     */
    public static Connection getConnection() throws SQLException {
        try {
            // Chargement du driver MySQL
            Class.forName("com.mysql.cj.jdbc.Driver");
            
            // Établissement de la connexion
            Connection connection = DriverManager.getConnection(DB_URL, DB_USERNAME, DB_PASSWORD);
            
            // Configuration de la connexion pour la persistance
            connection.setAutoCommit(true); // Auto-commit activé pour la persistance
            connection.setTransactionIsolation(Connection.TRANSACTION_READ_COMMITTED);
            
            System.out.println("Connexion à la base de données établie avec succès");
            return connection;
            
        } catch (ClassNotFoundException e) {
            System.err.println("Erreur: Driver MySQL non trouvé");
            throw new SQLException("Driver MySQL non trouvé", e);
        } catch (SQLException e) {
            System.err.println("Erreur de connexion à la base de données: " + e.getMessage());
            throw e;
        }
    }
    
    /**
     * Ferme la connexion à la base de données
     * @param connection - La connexion à fermer
     */
    public static void closeConnection(Connection connection) {
        if (connection != null) {
            try {
                connection.close();
                System.out.println("Connexion à la base de données fermée");
            } catch (SQLException e) {
                System.err.println("Erreur lors de la fermeture de la connexion: " + e.getMessage());
            }
        }
    }
    
    /**
     * Teste la connexion à la base de données
     * @return boolean - true si la connexion est valide, false sinon
     */
    public static boolean testConnection() {
        Connection conn = null;
        try {
            conn = getConnection();
            return conn != null && !conn.isClosed();
        } catch (SQLException e) {
            System.err.println("Test de connexion échoué: " + e.getMessage());
            return false;
        } finally {
            closeConnection(conn);
        }
    }
    
    /**
     * Vérifie si la base de données existe et contient les tables nécessaires
     * @return boolean - true si la base est prête, false sinon
     */
    public static boolean isDatabaseReady() {
        Connection conn = null;
        try {
            conn = getConnection();
            Statement stmt = conn.createStatement();
            
            // Vérifier que les tables existent
            stmt.executeQuery("SELECT COUNT(*) FROM users");
            stmt.executeQuery("SELECT COUNT(*) FROM todos");
            
            System.out.println("Base de données prête et accessible");
            return true;
            
        } catch (SQLException e) {
            System.err.println("Base de données non prête: " + e.getMessage());
            return false;
        } finally {
            closeConnection(conn);
        }
    }
}
