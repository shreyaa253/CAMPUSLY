package com.campusly.dao;

import com.campusly.util.DBConnection;
import com.campusly.util.PasswordUtil;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class AdminDAO {

    // Authenticate admin using email and password
    public boolean authenticateAdmin(
            String email, String password) {

        String sql = "SELECT password_hash FROM admins "
                   + "WHERE email = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, email);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {
                    String storedHash =
                        rs.getString("password_hash");

                    return PasswordUtil.verifyPassword(
                        password, storedHash
                    );
                }
            }

        } catch (SQLException e) {
            System.out.println("Admin authentication failed: "
                               + e.getMessage());
        }

        return false;
    }

    // Check whether admin email already exists
    public boolean adminEmailExists(String email) {

        String sql = "SELECT id FROM admins WHERE email = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, email);

            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }

        } catch (SQLException e) {
            System.out.println("Admin email check failed: "
                               + e.getMessage());
            return false;
        }
    }
}
