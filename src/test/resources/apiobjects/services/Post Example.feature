Feature: Post Example

  @Tag1
  Scenario:
    Given url DemoQaEndPointURL + BookStore
    And headers read('classpath:apiobjects/headers/Headers.json')
    And request read('Post Example.json')
    When method post
    Then print response

  @Tag2
  Scenario:
    * print 'ajay kumar'
    Given url Reqres + users
    And headers read('classpath:apiobjects/headers/Headers.json')
    And request read('Post Example.json')
    When method post
    Then print response
