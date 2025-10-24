-- Script simplifié pour créer la base de données et les tables
-- Exécuter avec: mysql -u root -p < setup_database.sql

-- Création de la base de données
CREATE DATABASE IF NOT EXISTS todo_app
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

-- Utilisation de la base de données
USE todo_app;

-- Table des utilisateurs
CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(100) NOT NULL,
    fullname VARCHAR(100) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Table des tâches
CREATE TABLE IF NOT EXISTS todos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    description VARCHAR(255) DEFAULT NULL,
    target_date DATETIME NOT NULL,
    is_done BOOLEAN DEFAULT FALSE,
    user_id INT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE ON UPDATE CASCADE,
    INDEX idx_user_id (user_id),
    INDEX idx_target_date (target_date),
    INDEX idx_is_done (is_done)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Insertion d'utilisateurs de test
INSERT INTO users (username, password, fullname) VALUES
('admin', 'admin123', 'Administrateur'),
('test', 'test123', 'Utilisateur Test'),
('demo', 'demo123', 'Utilisateur Démo');

-- Insertion de quelques tâches de test
INSERT INTO todos (title, description, target_date, is_done, user_id) VALUES
('Apprendre JSP', 'Maîtriser les bases de JSP et JSTL', '2024-12-31 23:59:59', FALSE, 1),
('Créer une application web', 'Développer une application complète avec JSP/Servlets', '2024-12-25 18:00:00', FALSE, 1),
('Configurer MySQL', 'Installer et configurer la base de données MySQL', '2024-12-20 12:00:00', TRUE, 1);

-- Vérification
SELECT 'Base de données créée avec succès!' as message;
SELECT COUNT(*) as total_users FROM users;
SELECT COUNT(*) as total_todos FROM todos;
