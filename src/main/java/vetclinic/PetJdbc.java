package vetclinic;

import java.sql.Connection;
import java.sql.SQLException;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class PetJdbc {

    static void main() {
        String sql = """
        select pet.pet_id, pet.name, species.name as species, pet.owner_id
        from pet
        join species on pet.species_id = species.species_id
        """;

        // Uppgift 8: Tests the secure search method
        IO.println("Searching for pets by name:");
        findPetsByName("Rex");
        findPetsByName("Bella");

        // Uppgift 7: List all pets using JDBC
        IO.println("\nAll registered pets:");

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

                IO.println(id+ " | " +name+ " | " + species + " | " + ownerId);
            }

            // Handles database-related errors & prints them for debugging
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
    // Uppgift 8: Search for pets using a parameterized query
    public static void findPetsByName(String name) {

        String sql = """
        select pet.pet_id, pet.name, species.name as species, pet.owner_id
        from pet
        join species on pet.species_id = species.species_id
        where pet.name = ?
        """;
        // Establishes connection and prepares SQL statement
        try (Connection connection = DatabaseConnection.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql)) {

            // Binds the name parameter to the SQL placeholder
            statement.setString(1, name);
            // Executes the query after the parameter has been assigned
            try (ResultSet resultSet = statement.executeQuery()) {

                // Iterates through matching pets
                while (resultSet.next()) {
                    int id = resultSet.getInt("pet_id");
                    String petName = resultSet.getString("name");
                    String species = resultSet.getString("species");
                    int ownerId = resultSet.getInt("owner_id");

                    IO.println(id + " | " + petName + " | " + species + " | " + ownerId);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}

