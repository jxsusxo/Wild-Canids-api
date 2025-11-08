package com.jgm.wildcanids.entity;

import jakarta.persistence.*;
import java.time.LocalDate;

@Entity
@Table(name = "canids")
public class canids {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long animalId;

    @Column(nullable = false)
    private String name;

    @Column(nullable = false, length = 2000)
    private String description;

    @Column(nullable = false)
    private String species;

    private LocalDate activeDate;

    private String image;

    public canids() {}

    public canids(String name, String description, String species, LocalDate activeDate, String image) {
        this.name = name;
        this.description = description;
        this.species = species;
        this.activeDate = activeDate;
        this.image = image;
    }

    // Getters and Setters
    public Long getAnimalId() { return animalId; }
    public void setAnimalId(Long animalId) { this.animalId = animalId; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    public String getSpecies() { return species; }
    public void setSpecies(String species) { this.species = species; }

    public LocalDate getActiveDate() { return activeDate; }
    public void setActiveDate(LocalDate activeDate) { this.activeDate = activeDate; }

    public String getImage() { return image; }
    public void setImage(String image) { this.image = image; }
}