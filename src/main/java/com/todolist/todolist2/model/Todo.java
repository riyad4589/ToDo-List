package com.todolist.todolist2.model;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.ZoneId;
import java.util.Date;
import java.util.Objects;

/**
 * Modèle représentant une tâche (todo) de l'application
 * Correspond à la table 'todos' de la base de données
 */
public class Todo {
    
    private int id;
    private String title;
    private String description;
    private LocalDateTime targetDate;
    private boolean isDone;
    private int userId;
    
    /**
     * Constructeur par défaut
     */
    public Todo() {
    }
    
    /**
     * Constructeur avec paramètres essentiels
     * @param title titre de la tâche
     * @param description description de la tâche
     * @param targetDate date cible
     * @param userId identifiant de l'utilisateur
     */
    public Todo(String title, String description, LocalDateTime targetDate, int userId) {
        this.title = title;
        this.description = description;
        this.targetDate = targetDate;
        this.userId = userId;
        this.isDone = false; // Par défaut, la tâche n'est pas terminée
    }
    
    /**
     * Constructeur complet
     * @param id identifiant unique
     * @param title titre de la tâche
     * @param description description de la tâche
     * @param targetDate date cible
     * @param isDone statut de la tâche
     * @param userId identifiant de l'utilisateur
     */
    public Todo(int id, String title, String description, LocalDateTime targetDate, boolean isDone, int userId) {
        this.id = id;
        this.title = title;
        this.description = description;
        this.targetDate = targetDate;
        this.isDone = isDone;
        this.userId = userId;
    }
    
    // Getters et Setters
    public int getId() {
        return id;
    }
    
    public void setId(int id) {
        this.id = id;
    }
    
    public String getTitle() {
        return title;
    }
    
    public void setTitle(String title) {
        this.title = title;
    }
    
    public String getDescription() {
        return description;
    }
    
    public void setDescription(String description) {
        this.description = description;
    }
    
    public LocalDateTime getTargetDate() {
        return targetDate;
    }
    
    public void setTargetDate(LocalDateTime targetDate) {
        this.targetDate = targetDate;
    }
    
    public boolean isDone() {
        return isDone;
    }
    
    public void setDone(boolean done) {
        isDone = done;
    }
    
    public int getUserId() {
        return userId;
    }
    
    public void setUserId(int userId) {
        this.userId = userId;
    }
    
    /**
     * Méthode utilitaire pour obtenir le statut sous forme de chaîne
     * @return String - "Terminé" ou "En cours"
     */
    public String getStatusText() {
        return isDone ? "Terminé" : "En cours";
    }
    
    /**
     * Méthode utilitaire pour obtenir la classe CSS selon le statut
     * @return String - classe CSS pour le style
     */
    public String getStatusClass() {
        return isDone ? "text-success" : "text-warning";
    }
    
    /**
     * Méthode utilitaire pour convertir LocalDateTime en Date pour JSTL
     * @return Date - la date convertie ou null si targetDate est null
     */
    public Date getTargetDateAsDate() {
        if (targetDate == null) {
            return null;
        }
        return Date.from(targetDate.atZone(ZoneId.systemDefault()).toInstant());
    }
    
    /**
     * Méthode statique pour obtenir la date de demain comme Date
     * @return Date - demain à 00:00
     */
    public static Date getTomorrowAsDate() {
        return Date.from(LocalDate.now().plusDays(1).atStartOfDay(ZoneId.systemDefault()).toInstant());
    }
    
    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (o == null || getClass() != o.getClass()) return false;
        Todo todo = (Todo) o;
        return id == todo.id;
    }
    
    @Override
    public int hashCode() {
        return Objects.hash(id);
    }
    
    @Override
    public String toString() {
        return "Todo{" +
                "id=" + id +
                ", title='" + title + '\'' +
                ", description='" + description + '\'' +
                ", targetDate=" + targetDate +
                ", isDone=" + isDone +
                ", userId=" + userId +
                '}';
    }
}
