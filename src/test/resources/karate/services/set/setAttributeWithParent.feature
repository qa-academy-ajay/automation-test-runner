@ignore
Feature: Set attribute value in a response with parent


  @setAttributeValueWithParent
  Scenario: 
    * def updatedJson = __arg.response

    * def arrayJsonPath = '$..' + __arg.parentAttributeName + '[0].' + __arg.attributeName
    * def directJsonPath = '$..' + __arg.parentAttributeName + '.' + __arg.attributeName
    * def valueToReplace = karate.JsonPath(updatedJson, arrayJsonPath)
    * def finalJsonPath = karate.sizeOf(valueToReplace > 0 ? arrayJsonPath : directJsonPath)

    * karate.set('updatedJson', finalJsonPath, __arg.attributeValue)
    * def replacedValue = karate.JsonPath(updatedJson, finalJsonPath)