package com.techstack.model;

import jakarta.persistence.*;

@Entity
@Table(name = "languages_known")
public class LanguageKnown {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;

    private String language;   // e.g. "English", "Hindi", "Kannada"
    private String proficiency; // e.g. "Fluent", "Intermediate", "Beginner"

    @ManyToOne
    @JoinColumn(name = "user_id")
    private User user;

    // Constructors
    public LanguageKnown() {}
    public LanguageKnown(String language, String proficiency, User user) {
        this.language = language;
        this.proficiency = proficiency;
        this.user = user;
    }

    // Getters & Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getLanguage() { return language; }
    public void setLanguage(String language) { this.language = language; }

    public String getProficiency() { return proficiency; }
    public void setProficiency(String proficiency) { this.proficiency = proficiency; }

    public User getUser() { return user; }
    public void setUser(User user) { this.user = user; }
}
