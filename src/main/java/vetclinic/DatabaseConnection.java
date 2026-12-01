package vetclinic;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DatabaseConnection {


//specify what database Java connects to
private static final String URL = "jdbc:mysql://localhost:3306/vetclinic";

//specify login credentials without hardcoded pw
private static final String USER = "root";
private static final String PASSWORD =
        System.getenv("vetclinic_password");

//a re-usable connection method
public static Connection getConnection() throws SQLException {
    return DriverManager.getConnection(URL, USER, PASSWORD);
}
}
