Feature: Get pet by ID

  Background:
    * url baseUrl

  Scenario: Successfully get a pet by id
    * def create = call read('classpath:features/helpers/create_and_return_pet_id.feature')
    * def petId = create.petId

    Given path '/pet', petId
    When method get
    Then status 200
    #Validar con schema
    And match response == read('classpath:features/responses/pet_success_schema.js')


