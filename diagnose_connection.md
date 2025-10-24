# Diagnostic du problème de connexion

## Étapes de diagnostic

### 1. Vérifier que MySQL est en cours d'exécution
```bash
# Sur Windows
net start mysql
# ou
services.msc (rechercher MySQL)

# Vérifier le statut
mysql --version
```

### 2. Créer la base de données
```bash
# Se connecter à MySQL
mysql -u root -p

# Exécuter le script de création
mysql -u root -p < database/setup_database.sql
```

### 3. Vérifier la configuration dans DBConnection.java
- URL: `jdbc:mysql://localhost:3306/todo_app`
- Username: `root`
- Password: `root` (modifier selon votre configuration)

### 4. Tester la connexion
```bash
# Compiler et exécuter le test
javac -cp "target/classes;target/lib/*" src/test/java/com/todolist/todolist2/TestDatabaseConnection.java
java -cp "target/classes;target/lib/*;src/test/java" com.todolist.todolist2.TestDatabaseConnection
```

## Problèmes courants et solutions

### Problème 1: Base de données n'existe pas
**Solution:** Exécuter le script `database/setup_database.sql`

### Problème 2: Mot de passe MySQL incorrect
**Solution:** Modifier le mot de passe dans `DBConnection.java` ligne 16

### Problème 3: Port MySQL incorrect
**Solution:** Vérifier que MySQL écoute sur le port 3306

### Problème 4: Driver MySQL manquant
**Solution:** Vérifier que `mysql-connector-j-8.0.33.jar` est dans le classpath

### Problème 5: Aucun utilisateur dans la base
**Solution:** Exécuter le script de création qui insère des utilisateurs de test

## Utilisateurs de test créés
- Username: `admin`, Password: `admin123`
- Username: `riyad`, Password: `riyad123`  
- Username: `azzam`, Password: `azzam123`
