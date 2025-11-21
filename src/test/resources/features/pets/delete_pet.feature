Feature: Delete an existing pet

  Background:
    * url baseUrl

  Scenario: Successfully delete a pet

    * def create = call read('classpath:features/helpers/create_and_return_pet_id.feature')
    * def petId = create.petId
    * def petIdStr = petId + ''

    Given path '/pet', petId
    And header api_key = 'special-key'
    When method delete
    Then status 200
    And match response.message == petIdStr

    Given path '/pet', petId
    When method get
    Then status 404