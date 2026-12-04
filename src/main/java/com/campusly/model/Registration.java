package com.campusly.model;

import java.sql.Timestamp;

public class Registration {

    private int id;
    private int studentId;
    private int courseId;
    private Timestamp registrationDate;

    // Default constructor
    public Registration() {
    }

    // Parameterized constructor
    public Registration(int id, int studentId,
                        int courseId,
                        Timestamp registrationDate) {

        this.id = id;
        this.studentId = studentId;
        this.courseId = courseId;
        this.registrationDate = registrationDate;
    }

    // Getters and Setters
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public int getStudentId() {
        return studentId;
    }

    public void setStudentId(int studentId) {
        this.studentId = studentId;
    }

    public int getCourseId() {
        return courseId;
    }

    public void setCourseId(int courseId) {
        this.courseId = courseId;
    }

    public Timestamp getRegistrationDate() {
        return registrationDate;
    }

    public void setRegistrationDate(Timestamp registrationDate) {
        this.registrationDate = registrationDate;
    }

    @Override
    public String toString() {
        return "Registration{" +
                "id=" + id +
                ", studentId=" + studentId +
                ", courseId=" + courseId +
                ", registrationDate=" + registrationDate +
                '}';
    }
}
