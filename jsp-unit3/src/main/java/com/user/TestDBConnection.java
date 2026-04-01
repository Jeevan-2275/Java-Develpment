package com.user;

import java.sql.Connection;

public class TestDBConnection {
    public static void main(String[] args) {
        System.out.println("Testing database connection...");
        try (Connection conn = DBConnection.getConnection()) {
            if (conn != null && !conn.isClosed()) {
                System.out.println("SUCCESS: Database connected!");
                System.out.println("Database: " + conn.getCatalog());
            }
        } catch (Exception e) {
            System.out.println("FAILED: Could not connect to database.");
            System.out.println("Error: " + e.getMessage());
        }
    }
}
