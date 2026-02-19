package com.techstack.model;

import jakarta.persistence.*;

@Entity
@Table(name = "projects")
public class Project {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;

    private String name;
    private String shortDescription;

    @Lob
    private String longDescription;

    private String thumbnailPath;
    private String techStack;
    private String githubLink;
    private String liveDemoLink;

    @ManyToOne
    @JoinColumn(name = "user_id", nullable = false)
    private User user;

    public Project() {}

    public Project(String name, String shortDescription, String longDescription,
                   String thumbnailPath, String techStack, String githubLink, String liveDemoLink, User user) {
        this.name = name;
        this.shortDescription = shortDescription;
        this.longDescription = longDescription;
        this.thumbnailPath = thumbnailPath;
        this.techStack = techStack;
        this.githubLink = githubLink;
        this.liveDemoLink = liveDemoLink;
        this.user = user;
    }

	public int getId() {
		return id;
	}

	public void setId(int id) {
		this.id = id;
	}

	public String getName() {
		return name;
	}

	public void setName(String name) {
		this.name = name;
	}

	public String getShortDescription() {
		return shortDescription;
	}

	public void setShortDescription(String shortDescription) {
		this.shortDescription = shortDescription;
	}

	public String getLongDescription() {
		return longDescription;
	}

	public void setLongDescription(String longDescription) {
		this.longDescription = longDescription;
	}

	public String getThumbnailPath() {
		return thumbnailPath;
	}

	public void setThumbnailPath(String thumbnailPath) {
		this.thumbnailPath = thumbnailPath;
	}

	public String getTechStack() {
		return techStack;
	}

	public void setTechStack(String techStack) {
		this.techStack = techStack;
	}

	public String getGithubLink() {
		return githubLink;
	}

	public void setGithubLink(String githubLink) {
		this.githubLink = githubLink;
	}

	public String getLiveDemoLink() {
		return liveDemoLink;
	}

	public void setLiveDemoLink(String liveDemoLink) {
		this.liveDemoLink = liveDemoLink;
	}

	public User getUser() {
		return user;
	}

	public void setUser(User user) {
		this.user = user;
	}

    // Getters & Setters
    
}
