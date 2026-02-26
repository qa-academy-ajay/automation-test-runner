Feature: Get Dog Facts

  Scenario:
    Given url EndPointURL + DogResources
    And headers read('classpath:apiobjects/headers/Headers.json')
    When method get
    Then status 200
    Then print response
