package vetclinic;

import jakarta.persistence.*;
import java.util.List;
import java.util.Map;

// Uppgift 7: List all pets using JPA/Hibernate
public class PetJpa {

    static void main() {

        // Retrieves the database password from the environment variable
        Map<String, String> properties = Map.of(
                "jakarta.persistence.jdbc.password",
                System.getenv("vetclinic_password")
        );

        // Creates the EntityManagerFactory and EntityManager
        try (EntityManagerFactory emf =
                     Persistence.createEntityManagerFactory("vetclinic", properties);
             EntityManager em = emf.createEntityManager()) {

            // Retrieves all pets using JPQL
            List<Pet> pets = em.createQuery(
                    "select p from Pet p", Pet.class
            ).getResultList();

            // Prints all registered pets
            for (Pet pet : pets) {
                IO.println(pet);
            }
        }
    }
}