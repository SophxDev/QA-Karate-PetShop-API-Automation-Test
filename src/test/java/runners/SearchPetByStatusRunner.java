package runners;

import com.intuit.karate.junit5.Karate;

public class SearchPetByStatusRunner {

    @Karate.Test
    Karate searchPetByStatus (){

        return Karate.run("classpath:features/pets/search_pet_by_status.feature");

    }
}
