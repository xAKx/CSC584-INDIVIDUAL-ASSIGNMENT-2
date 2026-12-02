package com.pwp.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public final class DBConnection {

    private static final String DATABASE_URL
            = "jdbc:derby://localhost:1527/StudentProfilesDB;create=true";
    private static final String DATABASE_USER = "app";
    private static final String DATABASE_PASSWORD = "app";

    private DBConnection() {
    }

    public static Connection getConnection() throws SQLException {
        return DriverManager.getConnection(
                DATABASE_URL, DATABASE_USER, DATABASE_PASSWORD);
    }
}
