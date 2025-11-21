Feature: Search pets by status

  Background:
    * url baseUrl

  Scenario:  Succesfully search pets by status

    * def petsStatusLoad = read('classpath:data/pets/find_pet_by_status_params.json')
    * def expectedStatus = petsStatusLoad.status

    Given path '/pet/findByStatus'
    And params petsStatusLoad
    When method get
    Then status 200
    And match each response[*].status == expectedStatus
