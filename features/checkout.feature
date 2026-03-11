Feature: SauceDemo Checkout Process
  As a customer
  I want to complete the checkout process
  So that I can purchase my items

  Background:
    Given user is logged in to SauceDemo

  # Checkout Step One - Valid Data
  Scenario: Complete checkout step one with valid data
    Given user has "Sauce Labs Backpack" in cart
    And user goes to cart
    And user clicks checkout
    When user enters first name "John"
    And user enters last name "Doe"
    And user enters postal code "12345"
    And user clicks continue
    Then user should be on checkout step two page

  Scenario: Checkout step one accepts alphanumeric postal code
    Given user has "Sauce Labs Backpack" in cart
    And user goes to cart
    And user clicks checkout
    When user enters first name "John"
    And user enters last name "Doe"
    And user enters postal code "AB1 2CD"
    And user clicks continue
    Then user should be on checkout step two page

  Scenario: Checkout step one accepts special characters in name
    Given user has "Sauce Labs Backpack" in cart
    And user goes to cart
    And user clicks checkout
    When user enters first name "Mary-Jane"
    And user enters last name "O'Connor"
    And user enters postal code "12345"
    And user clicks continue
    Then user should be on checkout step two page

  # Checkout Step One - Validation Errors
  Scenario: Checkout fails without first name
    Given user has "Sauce Labs Backpack" in cart
    And user goes to cart
    And user clicks checkout
    When user enters first name ""
    And user enters last name "Doe"
    And user enters postal code "12345"
    And user clicks continue
    Then user should see checkout error "Error: First Name is required"

  Scenario: Checkout fails without last name
    Given user has "Sauce Labs Backpack" in cart
    And user goes to cart
    And user clicks checkout
    When user enters first name "John"
    And user enters last name ""
    And user enters postal code "12345"
    And user clicks continue
    Then user should see checkout error "Error: Last Name is required"

  Scenario: Checkout fails without postal code
    Given user has "Sauce Labs Backpack" in cart
    And user goes to cart
    And user clicks checkout
    When user enters first name "John"
    And user enters last name "Doe"
    And user enters postal code ""
    And user clicks continue
    Then user should see checkout error "Error: Postal Code is required"

  Scenario: Checkout fails with all empty fields
    Given user has "Sauce Labs Backpack" in cart
    And user goes to cart
    And user clicks checkout
    When user clicks continue
    Then user should see checkout error "Error: First Name is required"

  Scenario: Error message can be closed on checkout
    Given user has "Sauce Labs Backpack" in cart
    And user goes to cart
    And user clicks checkout
    When user clicks continue
    Then user should see checkout error "Error: First Name is required"
    When user closes error message
    Then error message should not be visible

  # Checkout Step One - Navigation
  Scenario: Cancel checkout and return to cart
    Given user has "Sauce Labs Backpack" in cart
    And user goes to cart
    And user clicks checkout
    When user clicks cancel on checkout
    Then user should be on cart page

  # Checkout Step Two - Overview
  Scenario: View checkout overview with single item
    Given user has "Sauce Labs Backpack" in cart
    And user goes to cart
    And user clicks checkout
    And user enters checkout information "John" "Doe" "12345"
    And user clicks continue
    Then user should be on checkout step two page
    And checkout should display "Sauce Labs Backpack"
    And item total should be "$29.99"
    And tax should be calculated
    And total should be displayed

  Scenario: View checkout overview with multiple items
    Given user has "Sauce Labs Backpack" in cart
    And user has "Sauce Labs Bike Light" in cart
    And user goes to cart
    And user clicks checkout
    And user enters checkout information "John" "Doe" "12345"
    And user clicks continue
    Then checkout should have 2 items
    And item total should be "$39.98"

  Scenario: Verify payment and shipping information
    Given user has "Sauce Labs Backpack" in cart
    And user goes to cart
    And user clicks checkout
    And user enters checkout information "John" "Doe" "12345"
    And user clicks continue
    Then payment information should be visible
    And shipping information should be visible

  Scenario: Cancel from checkout overview
    Given user has "Sauce Labs Backpack" in cart
    And user goes to cart
    And user clicks checkout
    And user enters checkout information "John" "Doe" "12345"
    And user clicks continue
    When user clicks cancel on overview
    Then user should be on inventory page

  # Complete Checkout
  Scenario: Complete checkout successfully
    Given user has "Sauce Labs Backpack" in cart
    And user goes to cart
    And user clicks checkout
    And user enters checkout information "John" "Doe" "12345"
    And user clicks continue
    When user clicks finish
    Then user should see order confirmation
    And user should see "Thank you for your order!"
    And user should see pony express image

  Scenario: Complete checkout with multiple items
    Given user has "Sauce Labs Backpack" in cart
    And user has "Sauce Labs Bike Light" in cart
    And user has "Sauce Labs Onesie" in cart
    And user goes to cart
    And user clicks checkout
    And user enters checkout information "Jane" "Smith" "67890"
    And user clicks continue
    When user clicks finish
    Then user should see order confirmation

  Scenario: Return to home after checkout
    Given user has "Sauce Labs Backpack" in cart
    And user goes to cart
    And user clicks checkout
    And user enters checkout information "John" "Doe" "12345"
    And user clicks continue
    And user clicks finish
    When user clicks back home
    Then user should be on inventory page
    And cart badge should not be visible

  # Price Calculations
  Scenario: Verify tax calculation
    Given user has "Sauce Labs Backpack" in cart
    And user goes to cart
    And user clicks checkout
    And user enters checkout information "John" "Doe" "12345"
    And user clicks continue
    Then item total should be "$29.99"
    And tax should be "$2.40"
    And total should be "$32.39"

  Scenario: Verify total with most expensive item
    Given user has "Sauce Labs Fleece Jacket" in cart
    And user goes to cart
    And user clicks checkout
    And user enters checkout information "John" "Doe" "12345"
    And user clicks continue
    Then item total should be "$49.99"

  Scenario: Verify total with cheapest item
    Given user has "Sauce Labs Onesie" in cart
    And user goes to cart
    And user clicks checkout
    And user enters checkout information "John" "Doe" "12345"
    And user clicks continue
    Then item total should be "$7.99"

  Scenario: Verify total with all items
    Given user has "Sauce Labs Backpack" in cart
    And user has "Sauce Labs Bike Light" in cart
    And user has "Sauce Labs Bolt T-Shirt" in cart
    And user has "Sauce Labs Fleece Jacket" in cart
    And user has "Sauce Labs Onesie" in cart
    And user has "Test.allTheThings() T-Shirt (Red)" in cart
    And user goes to cart
    And user clicks checkout
    And user enters checkout information "John" "Doe" "12345"
    And user clicks continue
    Then item total should be "$129.94"

  # Data-Driven Checkout
  Scenario Outline: Checkout validation with different missing fields
    Given user has "Sauce Labs Backpack" in cart
    And user goes to cart
    And user clicks checkout
    When user enters first name "<first_name>"
    And user enters last name "<last_name>"
    And user enters postal code "<postal_code>"
    And user clicks continue
    Then user should see checkout error "<error_message>"

    Examples:
      | first_name | last_name | postal_code | error_message                    |
      |            | Doe       | 12345       | Error: First Name is required    |
      | John       |           | 12345       | Error: Last Name is required     |
      | John       | Doe       |             | Error: Postal Code is required   |
      |            |           |             | Error: First Name is required    |
      |            |           | 12345       | Error: First Name is required    |
      | John       |           |             | Error: Last Name is required     |
