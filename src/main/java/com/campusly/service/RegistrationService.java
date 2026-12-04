package com.campusly.service;

import com.campusly.dao.RegistrationDAO;
import com.campusly.model.Registration;

import java.util.Comparator;
import java.util.List;
import java.util.stream.Collectors;

public class RegistrationService {

    private final RegistrationDAO registrationDAO;

    public RegistrationService() {
        this.registrationDAO = new RegistrationDAO();
    }

    // 1. Register a student for a course
    public boolean enrollStudent(int studentId, int courseId) {

        if (studentId <= 0 || courseId <= 0) {
            return false;
        }

        return registrationDAO.registerForCourse(
            studentId, courseId
        );
    }

    // 2. Get a student's registration history
    public List<Registration> getStudentRegistrations(
            int studentId) {

        return registrationDAO
                .getRegistrationsByStudentId(studentId);
    }

    // 3. Get all registrations for admin
    public List<Registration> getAllRegistrations() {

        return registrationDAO.getAllRegistrations();
    }

    // 4. Sort registrations by latest date
    public List<Registration> getLatestRegistrations() {

        return registrationDAO.getAllRegistrations()
                .stream()
                .sorted(
                    Comparator.comparing(
                        Registration::getRegistrationDate,
                        Comparator.nullsLast(
                            Comparator.reverseOrder()
                        )
                    )
                )
                .collect(Collectors.toList());
    }

    // 5. Get total registration count
    public long getTotalRegistrations() {

        return registrationDAO.getAllRegistrations()
                .stream()
                .count();
    }
}
