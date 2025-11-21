package runners;

import com.intuit.karate.junit5.Karate;

public class UpdatePetRunner {

    @Karate.Test
    Karate updatePet(){

        return Karate.run("classpath:features/pets/update_pet.feature");

    }
}
