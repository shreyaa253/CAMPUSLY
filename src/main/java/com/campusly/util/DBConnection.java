package com.campusly.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {

    private static final String URL =
            "jdbc:mysql://localhost:3306/campusly_db?useSSL=false&serverTimezone=Asia/Kolkata";

    private static final String USER = "root";

    // Replace with your actual MySQL password
    private static final String PASSWORD = "PASSWORD";

    public static Connection getConnection() throws SQLException {

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            return DriverManager.getConnection(
                    URL, USER, PASSWORD
            );

        } catch (ClassNotFoundException e) {
            throw new SQLException(
                    "MySQL JDBC Driver not found!", e
            );
        }
    }
}
