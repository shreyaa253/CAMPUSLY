package com.campusly.dao;

import com.campusly.model.Registration;
import com.campusly.util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class RegistrationDAO {

    // 1. Register a student for a course using JDBC transaction
    public boolean registerForCourse(int studentId, int courseId) {

        String checkCourse =
            "SELECT available_seats FROM courses WHERE id = ? FOR UPDATE";

        String checkDuplicate =
            "SELECT id FROM registrations "
          + "WHERE student_id = ? AND course_id = ?";

        String updateSeats =
            "UPDATE courses SET available_seats = available_seats - 1 "
          + "WHERE id = ? AND available_seats > 0";

        String insertRegistration =
            "INSERT INTO registrations (student_id, course_id) "
          + "VALUES (?, ?)";

        Connection con = null;

        try {
            con = DBConnection.getConnection();
            con.setAutoCommit(false);

            // Check whether course exists and lock its row
            try (PreparedStatement ps =
                     con.prepareStatement(checkCourse)) {

                ps.setInt(1, courseId);

                try (ResultSet rs = ps.executeQuery()) {
                    if (!rs.next() || rs.getInt("available_seats") <= 0) {
                        con.rollback();
                        return false;
                    }
                }
            }

            // Prevent duplicate registration
            try (PreparedStatement ps =
                     con.prepareStatement(checkDuplicate)) {

                ps.setInt(1, studentId);
                ps.setInt(2, courseId);

                try (ResultSet rs = ps.executeQuery()) {
                    if (rs.next()) {
                        con.rollback();
                        return false;
                    }
                }
            }

            // Reduce available seats
            try (PreparedStatement ps =
                     con.prepareStatement(updateSeats)) {

                ps.setInt(1, courseId);

                if (ps.executeUpdate() == 0) {
                    con.rollback();
                    return false;
                }
            }

            // Insert registration record
            try (PreparedStatement ps =
                     con.prepareStatement(insertRegistration)) {

                ps.setInt(1, studentId);
                ps.setInt(2, courseId);
                ps.executeUpdate();
            }

            // Save both changes together
            con.commit();
            return true;

        } catch (SQLException e) {

            if (con != null) {
                try {
                    con.rollback();
                } catch (SQLException rollbackError) {
                    System.out.println("Rollback failed: "
                                       + rollbackError.getMessage());
                }
            }

            System.out.println("Registration failed: "
                               + e.getMessage());
            return false;

        } finally {

            if (con != null) {
                try {
                    con.setAutoCommit(true);
                    con.close();
                } catch (SQLException e) {
                    System.out.println("Connection closing failed: "
                                       + e.getMessage());
                }
            }
        }
    }

    // 2. Display registrations of a particular student
    public List<Registration> getRegistrationsByStudentId(int studentId) {

        List<Registration> registrations = new ArrayList<>();

        String sql = "SELECT * FROM registrations "
                   + "WHERE student_id = ? "
                   + "ORDER BY registration_date DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, studentId);

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    Registration registration = new Registration();

                    registration.setId(rs.getInt("id"));
                    registration.setStudentId(
                        rs.getInt("student_id")
                    );
                    registration.setCourseId(
                        rs.getInt("course_id")
                    );
                    registration.setRegistrationDate(
                        rs.getTimestamp("registration_date")
                    );

                    registrations.add(registration);
                }
            }

        } catch (SQLException e) {
            System.out.println("Registration history failed: "
                               + e.getMessage());
        }

        return registrations;
    }

    // 3. Retrieve all registrations for admin reports
    public List<Registration> getAllRegistrations() {

        List<Registration> registrations = new ArrayList<>();

        String sql = "SELECT * FROM registrations "
                   + "ORDER BY registration_date DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {

                Registration registration = new Registration();

                registration.setId(rs.getInt("id"));
                registration.setStudentId(
                    rs.getInt("student_id")
                );
                registration.setCourseId(
                    rs.getInt("course_id")
                );
                registration.setRegistrationDate(
                    rs.getTimestamp("registration_date")
                );

                registrations.add(registration);
            }

        } catch (SQLException e) {
            System.out.println("Fetching all registrations failed: "
                               + e.getMessage());
        }

        return registrations;
    }

    // 4. Count registrations for a particular course
    public int getRegistrationCount(int courseId) {

        String sql = "SELECT COUNT(*) FROM registrations "
                   + "WHERE course_id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, courseId);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1);
                }
            }

        } catch (SQLException e) {
            System.out.println("Registration count failed: "
                               + e.getMessage());
        }

        return 0;
    }
}
