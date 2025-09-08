package abcdemo;
import java.sql.*;

public class DatabaseUtil {
    private static final String URL = "jdbc:mysql://localhost:3306/user_management?useSSL=false&serverTimezone=UTC\r\n"	+ "";
    private static final String USERNAME = "root";
    private static final String PASSWORD = "Achal@7676";

    static {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver"); // Load MySQL driver
        } catch (ClassNotFoundException e) {
            throw new RuntimeException("MySQL Driver not found!", e);
        }
    }

    public static Connection getConnection() throws SQLException {
    	System.out.println("Connect");
        return DriverManager.getConnection(URL, USERNAME, PASSWORD);
    }
}
