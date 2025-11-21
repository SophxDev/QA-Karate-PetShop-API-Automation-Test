Feature: Reusable create pet feature

  Background:
    * url baseUrl
    * def petInfoLoad = read('classpath:/data/pets/create_pet.json')

  Scenario: Create pet and expose id
    Given path '/pet'
    And request petInfoLoad
    When method post
    Then status 200

    * def id = response.id
    * def pet = response