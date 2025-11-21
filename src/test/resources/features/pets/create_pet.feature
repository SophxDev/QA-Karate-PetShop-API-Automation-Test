Feature: Create a new Pet

  Background:
    * url baseUrl

  Scenario: Successfully create a new pet

    # Carga de JSON como obj karate
    * def petInfoLoad = read("classpath:data/pets/create_pet.json")
    * def petSchema = read('classpath:features/responses/pet_success_schema.js')

    Given path '/pet'
    And request petInfoLoad
    When method post
    Then status 200
    And match response == petSchema

    #Extraer ID
    * def petId = response.id


