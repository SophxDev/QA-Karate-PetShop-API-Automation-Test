package runners;

import com.intuit.karate.junit5.Karate;

public class CreatePetRunner {

    @Karate.Test
    Karate createPet(){

        return Karate.run("classpath:features/pets/create_pet.feature");

    }
}
