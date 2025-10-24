-- =====================================================
-- Script de création de la base de données Todo List
-- =====================================================
-- 
-- Ce script crée la base de données et les tables nécessaires
-- pour l'application Todo List développée avec JSP, Servlets et MySQL
--
-- Exécution: mysql -u root -p < init_database.sql
-- =====================================================

-- Suppression de la base de données si elle existe (ATTENTION: supprime toutes les données)
-- DÉCOMMENTER UNIQUEMENT POUR UNE NOUVELLE INSTALLATION
-- DROP DATABASE IF EXISTS todo_app;

-- Création de la base de données
CREATE DATABASE IF NOT EXISTS todo_app
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

-- Utilisation de la base de données
USE todo_app;

-- =====================================================
-- Table des utilisateurs
-- =====================================================
CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY COMMENT 'Identifiant unique de l\'utilisateur',
    username VARCHAR(50) NOT NULL UNIQUE COMMENT 'Nom d\'utilisateur unique',
    password VARCHAR(100) NOT NULL COMMENT 'Mot de passe (non chiffré pour la démo)',
    fullname VARCHAR(100) NOT NULL COMMENT 'Nom complet de l\'utilisateur',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT 'Date de création du compte',
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT 'Date de dernière modification'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Table des utilisateurs de l\'application';

-- =====================================================
-- Table des tâches (todos)
-- =====================================================
CREATE TABLE IF NOT EXISTS todos (
    id INT AUTO_INCREMENT PRIMARY KEY COMMENT 'Identifiant unique de la tâche',
    title VARCHAR(100) NOT NULL COMMENT 'Titre de la tâche',
    description VARCHAR(255) DEFAULT NULL COMMENT 'Description détaillée de la tâche',
    target_date DATETIME NOT NULL COMMENT 'Date et heure d\'échéance de la tâche',
    is_done BOOLEAN DEFAULT FALSE COMMENT 'Statut de la tâche (true = terminée, false = en cours)',
    user_id INT NOT NULL COMMENT 'Identifiant de l\'utilisateur propriétaire de la tâche',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT 'Date de création de la tâche',
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT 'Date de dernière modification',

    -- Contrainte de clé étrangère
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE ON UPDATE CASCADE,

    -- Index pour améliorer les performances
    INDEX idx_user_id (user_id),
    INDEX idx_target_date (target_date),
    INDEX idx_is_done (is_done),
    INDEX idx_user_status (user_id, is_done)

) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Table des tâches des utilisateurs';

-- =====================================================
-- Données de test
-- =====================================================

-- Insertion d'utilisateurs de test
INSERT INTO users (username, password, fullname) VALUES
('admin', 'admin123', 'Administrateur'),
('riyad', 'riyad123', 'Utilisateur Démo'),
('azzam', 'azzam123', 'Utilisateur Test');

-- Insertion de quelques tâches de test
INSERT INTO todos (title, description, target_date, is_done, user_id) VALUES
('Apprendre JSP', 'Maîtriser les bases de JSP et JSTL', '2024-12-31 23:59:59', FALSE, 1),
('Créer une application web', 'Développer une application complète avec JSP/Servlets', '2024-12-25 18:00:00', FALSE, 1),
('Configurer MySQL', 'Installer et configurer la base de données MySQL', '2024-12-20 12:00:00', TRUE, 1),
('Réviser les Servlets', 'Revoir les concepts de base des Servlets Java', '2024-12-15 14:30:00', TRUE, 2),
('Créer des pages JSP', 'Développer l\'interface utilisateur avec JSP', '2024-12-18 16:00:00', FALSE, 2),
('Tester l\'application', 'Effectuer des tests complets de l\'application', '2024-12-30 20:00:00', FALSE, 2);

-- =====================================================
-- Vérification de l'installation
-- =====================================================

-- Affichage des informations de la base de données
SELECT 'Base de données créée avec succès!' as message;
SELECT DATABASE() as current_database;
SELECT COUNT(*) as total_users FROM users;
SELECT COUNT(*) as total_todos FROM todos;

-- Affichage des tables créées
SHOW TABLES;

-- Affichage de la structure des tables
DESCRIBE users;
DESCRIBE todos;

-- Affichage des données de test
SELECT 'Utilisateurs créés:' as info;
SELECT id, username, fullname FROM users;

SELECT 'Tâches créées:' as info;
SELECT id, title, is_done, user_id FROM todos;
