package runners;

import com.intuit.karate.junit5.Karate;

public class GetPetRunner {

    @Karate.Test
    Karate getPets(){

        return Karate.run("classpath:features/pets/get_pet_by_id.feature");

    }
}
