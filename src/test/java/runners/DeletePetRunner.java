package runners;

import com.intuit.karate.junit5.Karate;

public class DeletePetRunner {

    @Karate.Test
    Karate deletePet(){

        return Karate.run("classpath:features/pets/delete_pet.feature");

    }
}
