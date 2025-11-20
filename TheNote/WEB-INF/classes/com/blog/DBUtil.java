package com.blog;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
public class DBUtil {
    private static String dbUrl = null;
    public static void init(String dbFilePath) throws ClassNotFoundException {
        Class.forName("org.sqlite.JDBC");
        dbUrl = "jdbc:sqlite:" + dbFilePath;
    }
    public static Connection getConnection() throws SQLException {
        if (dbUrl == null) throw new SQLException("DBUtil not initialized");
        return DriverManager.getConnection(dbUrl);
    }
}
