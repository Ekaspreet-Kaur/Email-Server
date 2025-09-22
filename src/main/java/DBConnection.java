import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {
    public static Connection getConnection() {
        Connection con = null;
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");  // Load driver
            con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/emailserverdb",
                    "root",
                    "MySQL123"
            );
            System.out.println("Connection established.");
        } catch (ClassNotFoundException e) {
            System.out.println("MySQL Driver not found.");
            e.printStackTrace();
        } catch (SQLException e) {
            System.out.println("Failed to connect.");
            e.printStackTrace();
        }
        return con;
    }
}