package util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.util.Properties;

public class DBConnection {
    // Updated DB_URL with required parameters
    private static final String DB_URL = "jdbc:mysql://localhost:3306/hospital_management" +
                                        "?useSSL=false" +
                                        "&allowPublicKeyRetrieval=true" +
                                        "&autoReconnect=true" +
                                        "&serverTimezone=UTC";
    private static final String DB_USER = "root";
    private static final String DB_PASSWORD = "123456";
    
    static {
        try {
        	
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            throw new RuntimeException("MySQL JDBC Driver not found", e);
        }
    }

    public static Connection getConnection() throws SQLException {
        Properties connectionProps = new Properties();
        connectionProps.put("user", DB_USER);
        connectionProps.put("password", DB_PASSWORD);
        
        return DriverManager.getConnection(DB_URL, connectionProps);
    }
}