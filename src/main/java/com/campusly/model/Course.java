package com.campusly.model;

public class Course {

    private int id;
    private String name;
    private String instructor;
    private String duration;
    private String category;
    private String description;
    private int totalSeats;
    private int availableSeats;

    // Default constructor
    public Course() {
    }

    // Parameterized constructor
    public Course(int id, String name, String instructor,
                  String duration, String category,
                  String description, int totalSeats,
                  int availableSeats) {

        this.id = id;
        this.name = name;
        this.instructor = instructor;
        this.duration = duration;
        this.category = category;
        this.description = description;
        this.totalSeats = totalSeats;
        this.availableSeats = availableSeats;
    }

    // Getters and Setters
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

    public String getInstructor() {
        return instructor;
    }

    public void setInstructor(String instructor) {
        this.instructor = instructor;
    }

    public String getDuration() {
        return duration;
    }

    public void setDuration(String duration) {
        this.duration = duration;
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

    public int getTotalSeats() {
        return totalSeats;
    }

    public void setTotalSeats(int totalSeats) {
        this.totalSeats = totalSeats;
    }

    public int getAvailableSeats() {
        return availableSeats;
    }

    public void setAvailableSeats(int availableSeats) {
        this.availableSeats = availableSeats;
    }

    // Check whether seats are available
    public boolean hasAvailableSeats() {
        return availableSeats > 0;
    }

    @Override
    public String toString() {
        return "Course{" +
                "id=" + id +
                ", name='" + name + '\'' +
                ", instructor='" + instructor + '\'' +
                ", duration='" + duration + '\'' +
                ", category='" + category + '\'' +
                ", availableSeats=" + availableSeats +
                '}';
    }
}
