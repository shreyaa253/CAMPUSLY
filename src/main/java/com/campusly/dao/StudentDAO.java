package com.campusly.dao;

import com.campusly.model.Student;
import com.campusly.util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class StudentDAO {

    // Register a new student
    public boolean registerStudent(Student student) {

        String sql = "INSERT INTO students "
                   + "(name, email, password_hash, mobile) "
                   + "VALUES (?, ?, ?, ?)";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, student.getName());
            ps.setString(2, student.getEmail());
            ps.setString(3, student.getPasswordHash());
            ps.setString(4, student.getMobile());

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            System.out.println("Student registration failed: "
                               + e.getMessage());
            return false;
        }
    }

    // Find student using email
    public Student getStudentByEmail(String email) {

        String sql = "SELECT * FROM students WHERE email = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, email);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {

                    Student student = new Student();

                    student.setId(rs.getInt("id"));
                    student.setName(rs.getString("name"));
                    student.setEmail(rs.getString("email"));
                    student.setPasswordHash(
                        rs.getString("password_hash")
                    );
                    student.setMobile(rs.getString("mobile"));
                    student.setCreatedAt(
                        rs.getTimestamp("created_at")
                    );

                    return student;
                }
            }

        } catch (SQLException e) {
            System.out.println("Student search failed: "
                               + e.getMessage());
        }

        return null;
    }

    // Check whether email already exists
    public boolean emailExists(String email) {

        String sql = "SELECT id FROM students WHERE email = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, email);

            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }

        } catch (SQLException e) {
            System.out.println("Email check failed: "
                               + e.getMessage());
            return false;
        }
    }
}
