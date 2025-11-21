Feature: Helper - Create pet and return only the ID

  Scenario:

    * def result = call read('classpath:features/common/reusable_create_pet.feature')
    * def petId = result.id