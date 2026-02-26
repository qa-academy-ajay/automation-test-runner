Feature: Login Validation
  This is description of feature

  @TestRun
  Scenario: Web Automation One
  This is description of web scenario
    Given the user launches the "https://www.bbc.com/" application in a new window
      And the user clicks on the "username" element at the "FacebookRegistration" page

#    When the user waits for the page to load
#    And the user waits for the "register" element to be "clickable" at the "FacebookRegistration" page
#    And the user clicks on the "register" element at the "FacebookRegistration" page
#    And the user waits for the "firstname" element to be "present" at the "FacebookRegistration" page
#    And the user enters "#(firstname1)" into the "firstname" input field at the "FacebookRegistration" page
#    And the user enters "#(lastname1)" into the "lastname" input field at the "FacebookRegistration" page
#    And the user enters "#(mobile1)" into the "mobile" input field at the "FacebookRegistration" page
#
#  Scenario: write data dictionary to excel
#  This is description of web scenario
#    Given the user launches the "@(TestSite)" application in a new window
#    When the user waits for the page to load
#    And the user stores text from matching cell where row num "1" and col num "0" in the "testTable" table at the "FacebookRegistration" page in the data dictionary to the "UserDetails1" list
#    And the user stores text from matching cell where row num "1" and col num "1" in the "testTable" table at the "FacebookRegistration" page in the data dictionary to the "UserDetails1" list
#    And the user stores text from matching cell where row num "1" and col num "2" in the "testTable" table at the "FacebookRegistration" page in the data dictionary to the "UserDetails1" list
#    And the user stores text from matching cell where row num "2" and col num "0" in the "testTable" table at the "FacebookRegistration" page in the data dictionary to the "UserDetails2" list
#    And the user stores text from matching cell where row num "2" and col num "1" in the "testTable" table at the "FacebookRegistration" page in the data dictionary to the "UserDetails2" list
#    And the user stores text from matching cell where row num "2" and col num "2" in the "testTable" table at the "FacebookRegistration" page in the data dictionary to the "UserDetails2" list
#    And the user add the "UserDetails1" list from data dictionary to the "UserDetails" list
##    And the user add the "UserDetails2" list from data dictionary to the "UserDetails" list
#    And the user writes the value of "UserDetails" from data dictionary to excel "UserDetails.xlsx" file at the "UserDetails" worksheet
#
#  Scenario Outline: Web Automation Two
#  This is description of web scenario
#    Given the user launches the "@(facebook)" application in a new window
#    When the user waits for the page to load
#    And the user waits for the "register" element to be "clickable" at the "FacebookRegistration" page
#    And the user clicks on the "register" element at the "FacebookRegistration" page
#    And the user waits for the "firstname" element to be "present" at the "FacebookRegistration" page
#    And the user enters "#(firstname2)" into the "firstname" input field at the "FacebookRegistration" page
#    And the user enters "#(lastname2)" into the "lastname" input field at the "FacebookRegistration" page
#    And the user enters "#(mobile2)" into the "mobile" input field at the "FacebookRegistration" page
#    Examples:
#      | day |
#      | 2   |
#
#  Scenario: PDF Automation
#    Given the user opens the "Resume_Ajay Kumar" pdf kept at "#(pdfFilepath)" path
#    When the user validates the orientation is in portrait mode "orientation" "HardStopOnFailure"
#    Then the user takes a screenshot of the active pdf
#    And the active pdf is closed
#
#  Scenario: Mobile Automation
#    Given the user launches "@(google)" in mobile browser
#
#  Scenario: Database Automation
#    Given DB connection for application "appName_DBType" is established
#
#  Scenario: API Automation
#    Given the user sends request using the "Post Example" karate feature
#    Given the user sends request using the "Post Example" karate feature with tag "Tag2"
#
