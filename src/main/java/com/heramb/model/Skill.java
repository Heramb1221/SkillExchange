package com.heramb.model;

import javax.persistence.*;
import java.time.LocalDate;

@Entity
@Table(name = "skills")
public class Skill {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false)
    private Long userId;

    @Column(nullable = false)
    private String skillName;

    @Column(nullable = false)
    private String category;

    @Column(length = 500)
    private String description;

    @Column
    private String location;

    @Column(nullable = false)
    private Boolean availability;

    @Column(nullable = false)
    private LocalDate createdDate;

    public Skill() {
    }

    public Skill(Long userId, String skillName, String category, String description, String location,
                 Boolean availability, LocalDate createdDate) {
        this.userId = userId;
        this.skillName = skillName;
        this.category = category;
        this.description = description;
        this.location = location;
        this.availability = availability;
        this.createdDate = createdDate;
    }

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public Long getUserId() {
        return userId;
    }

    public void setUserId(Long userId) {
        this.userId = userId;
    }

    public String getSkillName() {
        return skillName;
    }

    public void setSkillName(String skillName) {
        this.skillName = skillName;
    }

    public String getCategory() {
        return category;
    }

    public void setCategory(String category) {
        this.category = category;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public String getLocation() {
        return location;
    }

    public void setLocation(String location) {
        this.location = location;
    }

    public Boolean getAvailability() {
        return availability;
    }

    public void setAvailability(Boolean availability) {
        this.availability = availability;
    }

    public LocalDate getCreatedDate() {
        return createdDate;
    }

    public void setCreatedDate(LocalDate createdDate) {
        this.createdDate = createdDate;
    }
}
