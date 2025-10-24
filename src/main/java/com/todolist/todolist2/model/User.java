package com.todolist.todolist2.model;

import java.util.Objects;

/**
 * Modèle représentant un utilisateur de l'application
 * Correspond à la table 'users' de la base de données
 */
public class User {
    
    private int id;
    private String username;
    private String password;
    private String fullname;
    
    /**
     * Constructeur par défaut
     */
    public User() {
    }
    
    /**
     * Constructeur avec paramètres
     * @param username nom d'utilisateur
     * @param password mot de passe
     * @param fullname nom complet
     */
    public User(String username, String password, String fullname) {
        this.username = username;
        this.password = password;
        this.fullname = fullname;
    }
    
    /**
     * Constructeur complet
     * @param id identifiant unique
     * @param username nom d'utilisateur
     * @param password mot de passe
     * @param fullname nom complet
     */
    public User(int id, String username, String password, String fullname) {
        this.id = id;
        this.username = username;
        this.password = password;
        this.fullname = fullname;
    }
    
    // Getters et Setters
    public int getId() {
        return id;
    }
    
    public void setId(int id) {
        this.id = id;
    }
    
    public String getUsername() {
        return username;
    }
    
    public void setUsername(String username) {
        this.username = username;
    }
    
    public String getPassword() {
        return password;
    }
    
    public void setPassword(String password) {
        this.password = password;
    }
    
    public String getFullname() {
        return fullname;
    }
    
    public void setFullname(String fullname) {
        this.fullname = fullname;
    }
    
    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (o == null || getClass() != o.getClass()) return false;
        User user = (User) o;
        return id == user.id && Objects.equals(username, user.username);
    }
    
    @Override
    public int hashCode() {
        return Objects.hash(id, username);
    }
    
    @Override
    public String toString() {
        return "User{" +
                "id=" + id +
                ", username='" + username + '\'' +
                ", fullname='" + fullname + '\'' +
                '}';
    }
}
