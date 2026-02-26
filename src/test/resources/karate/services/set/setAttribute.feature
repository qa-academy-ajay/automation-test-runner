@ignore
Feature: Set attribute value in a response


  @setAttribute
  Scenario: 
    * def updatedJson = __arg.response
    * def directJsonPath = '$.' + __arg.attributeName
    * karate.set('updatedJson', finalJsonPath, __arg.attributeValue)
    * def replacedValue = karate.JsonPath(updatedJson, finalJsonPath)