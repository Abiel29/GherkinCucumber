Feature: SauceDemo Login
  As a user of SauceDemo
  I want to login to the application
  So that I can access the product inventory

  Background:
    Given user is on SauceDemo login page

  # Positive Test Cases
  Scenario: Successful login with standard user
    When user enters username "standard_user"
    And user enters password "secret_sauce"
    And user clicks login button
    Then user should be on inventory page
    And user should see products list
    And page title should be "Swag Labs"

  Scenario: Successful login with problem user
    When user enters username "problem_user"
    And user enters password "secret_sauce"
    And user clicks login button
    Then user should be on inventory page

  Scenario: Successful login with performance glitch user
    When user enters username "performance_glitch_user"
    And user enters password "secret_sauce"
    And user clicks login button
    Then user should be on inventory page

  Scenario: Successful login with error user
    When user enters username "error_user"
    And user enters password "secret_sauce"
    And user clicks login button
    Then user should be on inventory page

  Scenario: Successful login with visual user
    When user enters username "visual_user"
    And user enters password "secret_sauce"
    And user clicks login button
    Then user should be on inventory page

  # Negative Test Cases - Invalid Credentials
  Scenario: Login fails with locked out user
    When user enters username "locked_out_user"
    And user enters password "secret_sauce"
    And user clicks login button
    Then user should see error "Epic sadface: Sorry, this user has been locked out."
    And user should remain on login page

  Scenario: Login fails with invalid username
    When user enters username "invalid_user"
    And user enters password "secret_sauce"
    And user clicks login button
    Then user should see error "Epic sadface: Username and password do not match any user in this service"

  Scenario: Login fails with invalid password
    When user enters username "standard_user"
    And user enters password "wrong_password"
    And user clicks login button
    Then user should see error "Epic sadface: Username and password do not match any user in this service"

  Scenario: Login fails with both invalid credentials
    When user enters username "fake_user"
    And user enters password "fake_password"
    And user clicks login button
    Then user should see error "Epic sadface: Username and password do not match any user in this service"

  # Negative Test Cases - Empty Fields
  Scenario: Login fails with empty username
    When user enters username ""
    And user enters password "secret_sauce"
    And user clicks login button
    Then user should see error "Epic sadface: Username is required"

  Scenario: Login fails with empty password
    When user enters username "standard_user"
    And user enters password ""
    And user clicks login button
    Then user should see error "Epic sadface: Password is required"

  Scenario: Login fails with both empty fields
    When user clicks login button
    Then user should see error "Epic sadface: Username is required"

  # Negative Test Cases - Special Characters & Edge Cases
  Scenario: Login fails with SQL injection attempt in username
    When user enters username "' OR '1'='1"
    And user enters password "secret_sauce"
    And user clicks login button
    Then user should see error "Epic sadface: Username and password do not match any user in this service"

  Scenario: Login fails with XSS attempt in username
    When user enters username "<script>alert('xss')</script>"
    And user enters password "secret_sauce"
    And user clicks login button
    Then user should see error "Epic sadface: Username and password do not match any user in this service"

  Scenario: Login fails with spaces only in username
    When user enters username "   "
    And user enters password "secret_sauce"
    And user clicks login button
    Then user should see error "Epic sadface: Username and password do not match any user in this service"

  Scenario: Login fails with very long username
    When user enters username "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa"
    And user enters password "secret_sauce"
    And user clicks login button
    Then user should see error "Epic sadface: Username and password do not match any user in this service"

  # UI Validation
  Scenario: Error message can be closed
    When user clicks login button
    Then user should see error "Epic sadface: Username is required"
    When user closes error message
    Then error message should not be visible

  Scenario: Login form elements are visible
    Then username field should be visible
    And password field should be visible
    And login button should be visible
    And login logo should be visible

  # Data-Driven Testing
  Scenario Outline: Login with different valid users
    When user enters username "<username>"
    And user enters password "secret_sauce"
    And user clicks login button
    Then user should be on inventory page

    Examples:
      | username                |
      | standard_user           |
      | problem_user            |
      | performance_glitch_user |
      | error_user              |
      | visual_user             |

  Scenario Outline: Login fails with invalid credentials combinations
    When user enters username "<username>"
    And user enters password "<password>"
    And user clicks login button
    Then user should see error "<error_message>"

    Examples:
      | username      | password      | error_message                                                             |
      | invalid       | secret_sauce  | Epic sadface: Username and password do not match any user in this service |
      | standard_user | invalid       | Epic sadface: Username and password do not match any user in this service |
      | invalid       | invalid       | Epic sadface: Username and password do not match any user in this service |
      |               | secret_sauce  | Epic sadface: Username is required                                        |
      | standard_user |               | Epic sadface: Password is required                                        |
      |               |               | Epic sadface: Username is required                                        |
      | locked_out_user | secret_sauce | Epic sadface: Sorry, this user has been locked out.                      |
