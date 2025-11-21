Feature: Update an existing pet

  Background:
    * url baseUrl

  Scenario: Successfully update a pet

    * def create = call read('classpath:features/helpers/create_and_return_pet_id.feature')
    * def petId = create.petId

    * def updateInfoPetLoad =
    """
    {
      "id": 0,
      "category": {
        "name": "cat"
      },
      "name": "Kitty",
      "photoUrls": [
        "None"
      ],
      "tags": [
        {
          "name": "cute"
        },
        {
          "name": "small"
        }
      ],
      "status": "unavailable"
    }

    """
    * set updateInfoPetLoad.id = petId

    Given path '/pet'
    And request updateInfoPetLoad
    When method put
    Then status 200

    And match response.id == petId
    And match response.category.name == "cat"
    And match response.name == "Kitty"
    And match response.status == "unavailable"



