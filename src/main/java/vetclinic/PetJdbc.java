package vetclinic;

import java.sql.Connection;
import java.sql.SQLException;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class PetJdbc {

    static void main() {
        String sql = "select * from pet";

        // Try-with-resources. Calls connection method and auto-closes all resources when finished
        try (Connection connection = DatabaseConnection.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql);
             ResultSet resultSet = statement.executeQuery()) {

            // Iterates through each row returned by the SQL query
            while (resultSet.next()) {
                int id = resultSet.getInt("pet_id");
                String name = resultSet.getString("name");
                String species = resultSet.getString("species");
                int ownerId = resultSet.getInt("owner_id");

                IO.println(id + " | " + name + " | " + species + " | " + ownerId);
            }

            // Handles database-related errors & prints them for debugging
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}