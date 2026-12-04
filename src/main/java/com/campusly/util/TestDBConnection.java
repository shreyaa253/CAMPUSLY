package com.campusly.util;

import java.sql.Connection;
import java.sql.DatabaseMetaData;
import java.sql.SQLException;

public class TestDBConnection {

    public static void main(String[] args) {

        try (Connection con = DBConnection.getConnection()) {

            System.out.println("================================");
            System.out.println("       CAMPUSLY DATABASE");
            System.out.println("================================");

            System.out.println("Connection Successful!");

            DatabaseMetaData meta = con.getMetaData();

            System.out.println(
                "Database: " + meta.getDatabaseProductName()
            );

            System.out.println(
                "Version: " + meta.getDatabaseProductVersion()
            );

            System.out.println(
                "Connected URL: " + meta.getURL()
            );

            System.out.println("================================");

        } catch (SQLException e) {

            System.out.println("Database Connection Failed!");
            System.out.println("Reason: " + e.getMessage());

            e.printStackTrace();
        }
    }
}
