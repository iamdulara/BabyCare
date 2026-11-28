
package com.babycare.util;

import java.io.InputStream;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.util.Properties;

public final class DBConnection {

    private static final String URL;
    private static final String USER;
    private static final String PASS;

    static {
        try (InputStream in = DBConnection.class.getClassLoader()
                .getResourceAsStream("db/app.properties")) {

            if (in == null) {
                throw new IllegalStateException(
                    "db/app.properties not found in classpath"
                );
            }

            Properties p = new Properties();
            p.load(in);

            String driver = p.getProperty("db.driver");
            URL = p.getProperty("db.url");
            USER = p.getProperty("db.username");
            PASS = p.getProperty("db.password");

            if (driver == null || URL == null ||
                USER == null || PASS == null) {
                throw new IllegalStateException(
                    "Missing database configuration in app.properties"
                );
            }

            Class.forName(driver);

            System.out.println("BABYCARE: Database configuration loaded.");

        } catch (Exception e) {
            System.err.println(
                "BABYCARE: Database configuration loading failed!"
            );
            e.printStackTrace();

            throw new ExceptionInInitializerError(e);
        }
    }

    private DBConnection() {
    }

    public static Connection get() throws SQLException {

        try {
            Connection con = DriverManager.getConnection(
                URL, USER, PASS
            );

            System.out.println(
                "BABYCARE DATABASE CONNECTED SUCCESSFULLY!"
            );

            return con;

        } catch (SQLException e) {

            System.err.println(
                "BABYCARE DATABASE CONNECTION FAILED!"
            );

            System.err.println("SQL Error: " + e.getMessage());
            System.err.println("SQL State: " + e.getSQLState());
            System.err.println("Error Code: " + e.getErrorCode());

            throw e;
        }
    }
}
