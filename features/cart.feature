Feature: SauceDemo Shopping Cart
  As a logged in user
  I want to manage items in my cart
  So that I can purchase products

  Background:
    Given user is logged in to SauceDemo

  # Add to Cart - Single Items
  Scenario: Add Sauce Labs Backpack to cart
    When user adds "Sauce Labs Backpack" to cart
    Then cart badge should show "1"
    And "Sauce Labs Backpack" button should change to "Remove"

  Scenario: Add Sauce Labs Bike Light to cart
    When user adds "Sauce Labs Bike Light" to cart
    Then cart badge should show "1"

  Scenario: Add Sauce Labs Bolt T-Shirt to cart
    When user adds "Sauce Labs Bolt T-Shirt" to cart
    Then cart badge should show "1"

  Scenario: Add Sauce Labs Fleece Jacket to cart
    When user adds "Sauce Labs Fleece Jacket" to cart
    Then cart badge should show "1"

  Scenario: Add Sauce Labs Onesie to cart
    When user adds "Sauce Labs Onesie" to cart
    Then cart badge should show "1"

  Scenario: Add Test.allTheThings() T-Shirt to cart
    When user adds "Test.allTheThings() T-Shirt (Red)" to cart
    Then cart badge should show "1"

  # Add to Cart - Multiple Items
  Scenario: Add two items to cart
    When user adds "Sauce Labs Backpack" to cart
    And user adds "Sauce Labs Bike Light" to cart
    Then cart badge should show "2"

  Scenario: Add three items to cart
    When user adds "Sauce Labs Backpack" to cart
    And user adds "Sauce Labs Bike Light" to cart
    And user adds "Sauce Labs Bolt T-Shirt" to cart
    Then cart badge should show "3"

  Scenario: Add all six items to cart
    When user adds "Sauce Labs Backpack" to cart
    And user adds "Sauce Labs Bike Light" to cart
    And user adds "Sauce Labs Bolt T-Shirt" to cart
    And user adds "Sauce Labs Fleece Jacket" to cart
    And user adds "Sauce Labs Onesie" to cart
    And user adds "Test.allTheThings() T-Shirt (Red)" to cart
    Then cart badge should show "6"

  # Remove from Cart - From Inventory Page
  Scenario: Remove single item from cart on inventory page
    Given user adds "Sauce Labs Backpack" to cart
    When user removes "Sauce Labs Backpack" from cart
    Then cart badge should not be visible
    And "Sauce Labs Backpack" button should change to "Add to cart"

  Scenario: Remove one item when multiple items in cart
    Given user adds "Sauce Labs Backpack" to cart
    And user adds "Sauce Labs Bike Light" to cart
    When user removes "Sauce Labs Backpack" from cart
    Then cart badge should show "1"

  Scenario: Remove all items from cart on inventory page
    Given user adds "Sauce Labs Backpack" to cart
    And user adds "Sauce Labs Bike Light" to cart
    When user removes "Sauce Labs Backpack" from cart
    And user removes "Sauce Labs Bike Light" from cart
    Then cart badge should not be visible

  # Cart Page - View Contents
  Scenario: View cart with single item
    Given user adds "Sauce Labs Backpack" to cart
    When user clicks on cart icon
    Then user should be on cart page
    And cart should display "Sauce Labs Backpack"
    And item quantity should be "1"
    And item price should be "$29.99"

  Scenario: View cart with multiple items
    Given user adds "Sauce Labs Backpack" to cart
    And user adds "Sauce Labs Bike Light" to cart
    When user clicks on cart icon
    Then user should be on cart page
    And cart should have 2 items

  Scenario: View empty cart
    When user clicks on cart icon
    Then user should be on cart page
    And cart should be empty

  Scenario: Verify cart item details
    Given user adds "Sauce Labs Fleece Jacket" to cart
    When user clicks on cart icon
    Then cart should display "Sauce Labs Fleece Jacket"
    And item price should be "$49.99"
    And item description should be visible

  # Cart Page - Remove Items
  Scenario: Remove item from cart page
    Given user adds "Sauce Labs Backpack" to cart
    And user clicks on cart icon
    When user removes item from cart page
    Then cart should be empty
    And cart badge should not be visible

  Scenario: Remove one of multiple items from cart page
    Given user adds "Sauce Labs Backpack" to cart
    And user adds "Sauce Labs Bike Light" to cart
    And user clicks on cart icon
    When user removes "Sauce Labs Backpack" from cart page
    Then cart should have 1 items
    And cart should display "Sauce Labs Bike Light"

  # Cart Page - Navigation
  Scenario: Continue shopping from cart
    Given user adds "Sauce Labs Backpack" to cart
    And user clicks on cart icon
    When user clicks continue shopping
    Then user should be on inventory page
    And cart badge should show "1"

  Scenario: Proceed to checkout from cart
    Given user adds "Sauce Labs Backpack" to cart
    And user clicks on cart icon
    When user clicks checkout
    Then user should be on checkout step one page

  Scenario: Cart persists after continue shopping
    Given user adds "Sauce Labs Backpack" to cart
    And user clicks on cart icon
    And user clicks continue shopping
    When user adds "Sauce Labs Bike Light" to cart
    And user clicks on cart icon
    Then cart should have 2 items

  # Add to Cart from Product Detail Page
  Scenario: Add item to cart from product detail page
    When user clicks on "Sauce Labs Backpack"
    And user adds item from detail page
    Then cart badge should show "1"

  Scenario: Remove item from product detail page
    When user clicks on "Sauce Labs Backpack"
    And user adds item from detail page
    And user removes item from detail page
    Then cart badge should not be visible

  Scenario: Navigate back to products from detail page
    When user clicks on "Sauce Labs Backpack"
    And user clicks back to products
    Then user should be on inventory page

  # Edge Cases
  Scenario: Cart badge updates correctly after multiple add/remove
    When user adds "Sauce Labs Backpack" to cart
    And user adds "Sauce Labs Bike Light" to cart
    And user removes "Sauce Labs Backpack" from cart
    And user adds "Sauce Labs Bolt T-Shirt" to cart
    Then cart badge should show "2"

  Scenario: Cart persists after page refresh
    Given user adds "Sauce Labs Backpack" to cart
    When user refreshes the page
    Then cart badge should show "1"
