# 📝 Todo List Application

[![Java](https://img.shields.io/badge/Java-17-orange.svg)](https://www.oracle.com/java/)
[![JSP](https://img.shields.io/badge/JSP-2.3-blue.svg)](https://www.oracle.com/technical-resources/articles/javaee/jsp.html)
[![MySQL](https://img.shields.io/badge/MySQL-8.0-blue.svg)](https://www.mysql.com/)
[![Maven](https://img.shields.io/badge/Maven-3.6+-red.svg)](https://maven.apache.org/)
[![Bootstrap](https://img.shields.io/badge/Bootstrap-5.3-purple.svg)](https://getbootstrap.com/)

Une application web moderne de gestion de tâches développée avec **JSP**, **Servlets**, **MySQL** et **Bootstrap 5**. Cette application permet aux utilisateurs de créer, modifier, supprimer et organiser leurs tâches avec une interface utilisateur intuitive et responsive.

## 👥 Auteurs

- **Majghirou Mohamed Riyad**
- **Azzam Mohamed**

## 🚀 Fonctionnalités

### ✨ Fonctionnalités Principales
- **🔐 Authentification** : Système de connexion/déconnexion sécurisé
- **📝 Gestion des Tâches** : Création, modification, suppression et marquage des tâches
- **📊 Statistiques** : Tableau de bord avec statistiques personnalisées
- **🔍 Filtrage** : Filtrage des tâches par statut (Toutes, En cours, Terminées)
- **📅 Dates d'échéance** : Gestion des dates cibles pour chaque tâche

### 🎨 Interface Utilisateur
- **Design Moderne** : Interface élégante avec Bootstrap 5 et CSS personnalisé
- **Animations Fluides** : Transitions et effets visuels pour une meilleure UX
- **Thème Cohérent** : Palette de couleurs professionnelle et accessible
- **Navigation Intuitive** : Menu sidebar et navigation claire

## 🛠️ Technologies Utilisées

### Backend
- **Java 17** - Langage de programmation principal
- **JSP 2.3** - Pages dynamiques côté serveur
- **Servlets 4.0** - Gestion des requêtes HTTP
- **JSTL 1.2** - Bibliothèque de balises JSP
- **MySQL 8.0** - Base de données relationnelle

### Frontend
- **Bootstrap 5.3** - Framework CSS responsive
- **Font Awesome 6.0** - Icônes vectorielles
- **JavaScript ES6** - Interactivité côté client
- **CSS3** - Styles personnalisés et animations

### Outils de Développement
- **Maven 3.6+** - Gestion des dépendances et build
- **Apache Tomcat 9** - Serveur d'application
- **JUnit 5** - Tests unitaires
- **Git** - Contrôle de version

## 📁 Structure du Projet

```
todo-list2/
├── 📁 src/
│   ├── 📁 main/
│   │   ├── 📁 java/com/todolist/todolist2/
│   │   │   ├── 📁 dao/           # Couche d'accès aux données
│   │   │   │   ├── TodoDAO.java
│   │   │   │   └── UserDAO.java
│   │   │   ├── 📁 filter/        # Filtres de requête
│   │   │   │   └── CharacterEncodingFilter.java
│   │   │   ├── 📁 model/         # Modèles de données
│   │   │   │   ├── Todo.java
│   │   │   │   └── User.java
│   │   │   ├── 📁 servlet/      # Contrôleurs
│   │   │   │   ├── LoginServlet.java
│   │   │   │   ├── LogoutServlet.java
│   │   │   │   ├── RegisterServlet.java
│   │   │   │   └── TodoServlet.java
│   │   │   └── 📁 util/         # Utilitaires
│   │   │       └── DBConnection.java
│   │   ├── 📁 resources/        # Ressources de configuration
│   │   └── 📁 webapp/           # Interface web
│   │       ├── 📁 css/          # Styles personnalisés
│   │       ├── 📁 WEB-INF/      # Configuration web
│   │       └── 📄 *.jsp         # Pages JSP
│   └── 📁 test/                 # Tests unitaires
├── 📁 database/                 # Scripts de base de données
├── 📄 pom.xml                   # Configuration Maven
├── 📄 README.md                 # Documentation
└── 📄 mvnw                     # Wrapper Maven
```

## 🗄️ Base de Données

### Schéma de la Base de Données

#### Table `users`
| Champ | Type | Description |
|-------|------|-------------|
| `id` | INT | Identifiant unique (PK) |
| `username` | VARCHAR(50) | Nom d'utilisateur unique |
| `password` | VARCHAR(100) | Mot de passe |
| `fullname` | VARCHAR(100) | Nom complet |
| `created_at` | TIMESTAMP | Date de création |
| `updated_at` | TIMESTAMP | Date de modification |

#### Table `todos`
| Champ | Type | Description |
|-------|------|-------------|
| `id` | INT | Identifiant unique (PK) |
| `title` | VARCHAR(100) | Titre de la tâche |
| `description` | VARCHAR(255) | Description détaillée |
| `target_date` | DATETIME | Date d'échéance |
| `is_done` | BOOLEAN | Statut (terminée/en cours) |
| `user_id` | INT | ID utilisateur (FK) |
| `created_at` | TIMESTAMP | Date de création |
| `updated_at` | TIMESTAMP | Date de modification |

## 🚀 Installation et Configuration

### Prérequis
- **Java 17** ou supérieur
- **Apache Maven 3.6+**
- **MySQL 8.0** ou supérieur
- **Apache Tomcat 9** ou supérieur

### 1. Cloner le Projet
```bash
git clone https://github.com/votre-username/todo-list2.git
cd todo-list2
```

### 2. Configuration de la Base de Données

#### Créer la Base de Données
```sql
-- Se connecter à MySQL
mysql -u root -p

-- Exécuter le script de création
source database/create_database.sql
```

#### Configuration de la Connexion
Modifiez le fichier `src/main/java/com/todolist/todolist2/util/DBConnection.java` :

```java
private static final String URL = "jdbc:mysql://localhost:3306/todo_app";
private static final String USERNAME = "votre_username";
private static final String PASSWORD = "votre_password";
```

### 3. Compilation et Déploiement

#### Avec Maven
```bash
# Compiler le projet
mvn clean compile

# Créer le package WAR
mvn clean package

# Le fichier WAR sera créé dans target/todo-list2-1.0-SNAPSHOT.war
```

#### Déploiement sur Tomcat
1. Copiez le fichier WAR dans le dossier `webapps` de Tomcat
2. Démarrez Tomcat
3. Accédez à l'application via `http://localhost:8080/todo-list2-1.0-SNAPSHOT/`


## 📸 Captures d'Écran


### 🔐 Page de Connexion
![Page de connexion](screenshots/login.png)
*Formulaire de connexion avec design moderne*

### 🔐 Page de Création de Compte
![Page de connexion](screenshots/sign-up.png)
*Formulaire de creation de compte avec design moderne*

### 🏠 Page d'Accueil
![Page d'accueil](screenshots/dashboard.png)
*Interface d'accueil*


### ➕ Création de Tâche
![Création de tâche](screenshots/add-task.png)
*Formulaire de création de nouvelle tâche*


## 📖 Guide d'Utilisation

### 🔐 Connexion
1. Accédez à la page de connexion
2. Créer un nouveau compte

### 📝 Gestion des Tâches
1. **Créer une tâche** : Cliquez sur "Nouvelle Tâche"
2. **Modifier** : Cliquez sur le bouton "Modifier" dans une tâche
3. **Marquer comme terminée** : Cliquez sur "Terminé"
4. **Supprimer** : Cliquez sur "Supprimer" (avec confirmation)

### 🔍 Filtrage
- **Toutes** : Affiche toutes les tâches
- **En cours** : Affiche uniquement les tâches non terminées
- **Terminées** : Affiche uniquement les tâches terminées

## 📞 Contact

- **Majghirou Mohamed Riyad** - [GitHub](https://github.com/riyad4589) - [LinkedIn](https://www.linkedin.com/in/mohamed-riyad-majghirou-5b62aa388/)
- **Azzam Mohamed** - [GitHub](https://github.com/Azzammoo10) - [LinkedIn](https://www.linkedin.com/in/mohamed-azzam-93115823a/)


---

<div align="center">
  <p>Développé par <strong>Majghirou Mohamed Riyad</strong> et <strong>Azzam Mohamed</strong></p>
  <p>⭐ N'hésitez pas à donner une étoile si ce projet vous a aidé !</p>
</div>