
package com.campusly.setup;

import com.campusly.util.DBConnection;
import com.campusly.util.PasswordUtil;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.Scanner;

public class CreateAdmin {

    public static void main(String[] args) {

        Scanner sc = new Scanner(System.in);

        String name = "CAMPUSLY Administrator";
        String email = "admin@campusly.com";

        System.out.println("====================================");
        System.out.println("       CAMPUSLY ADMIN SETUP");
        System.out.println("====================================");

        System.out.print("Enter admin password: ");
        String password = sc.nextLine();

        if (password.length() < 8) {
            System.out.println("Password must contain at least 8 characters.");
            sc.close();
            return;
        }

        String checkSql =
                "SELECT id FROM admins WHERE email = ?";

        String insertSql =
                "INSERT INTO admins (name, email, password_hash) VALUES (?, ?, ?)";

        try (Connection con = DBConnection.getConnection()) {

            // Check whether admin already exists
            try (PreparedStatement check =
                    con.prepareStatement(checkSql)) {

                check.setString(1, email);

                try (ResultSet rs = check.executeQuery()) {

                    if (rs.next()) {
                        System.out.println("Admin account already exists!");
                        sc.close();
                        return;
                    }
                }
            }

            // Hash password
            String hashedPassword =
                    PasswordUtil.hashPassword(password);

            // Insert admin
            try (PreparedStatement ps =
                    con.prepareStatement(insertSql)) {

                ps.setString(1, name);
                ps.setString(2, email);
                ps.setString(3, hashedPassword);

                int rows = ps.executeUpdate();

                if (rows > 0) {
                    System.out.println("\nAdmin account created successfully!");
                    System.out.println("Admin Name: " + name);
                    System.out.println("Admin Email: " + email);
                    System.out.println("Password: Securely hashed");
                }
            }

        } catch (Exception e) {
            System.out.println("Admin setup failed!");
            e.printStackTrace();
        }

        sc.close();
    }
}

