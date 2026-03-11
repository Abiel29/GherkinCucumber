Feature: SauceDemo Product Inventory
  As a logged in user
  I want to browse and sort products
  So that I can find items to purchase

  Background:
    Given user is logged in to SauceDemo

  # Product Display
  Scenario: View all products on inventory page
    Then user should see 6 products on inventory page

  Scenario: All products have images
    Then all products should have images

  Scenario: All products have names
    Then all products should have names

  Scenario: All products have descriptions
    Then all products should have descriptions

  Scenario: All products have prices
    Then all products should have prices

  Scenario: All products have add to cart button
    Then all products should have add to cart button

  # Verify Each Product
  Scenario: Verify Sauce Labs Backpack details
    Then product "Sauce Labs Backpack" should have price "$29.99"
    And product "Sauce Labs Backpack" should be visible

  Scenario: Verify Sauce Labs Bike Light details
    Then product "Sauce Labs Bike Light" should have price "$9.99"

  Scenario: Verify Sauce Labs Bolt T-Shirt details
    Then product "Sauce Labs Bolt T-Shirt" should have price "$15.99"

  Scenario: Verify Sauce Labs Fleece Jacket details
    Then product "Sauce Labs Fleece Jacket" should have price "$49.99"

  Scenario: Verify Sauce Labs Onesie details
    Then product "Sauce Labs Onesie" should have price "$7.99"

  Scenario: Verify Test.allTheThings() T-Shirt details
    Then product "Test.allTheThings() T-Shirt (Red)" should have price "$15.99"

  # Sorting - Name
  Scenario: Default sort is Name A to Z
    Then first product should be "Sauce Labs Backpack"
    And last product should be "Test.allTheThings() T-Shirt (Red)"

  Scenario: Sort products by name A to Z
    When user sorts products by "Name (A to Z)"
    Then first product should be "Sauce Labs Backpack"
    And last product should be "Test.allTheThings() T-Shirt (Red)"

  Scenario: Sort products by name Z to A
    When user sorts products by "Name (Z to A)"
    Then first product should be "Test.allTheThings() T-Shirt (Red)"
    And last product should be "Sauce Labs Backpack"

  # Sorting - Price
  Scenario: Sort products by price low to high
    When user sorts products by "Price (low to high)"
    Then first product should be "Sauce Labs Onesie"
    And first product price should be "$7.99"
    And last product should be "Sauce Labs Fleece Jacket"
    And last product price should be "$49.99"

  Scenario: Sort products by price high to low
    When user sorts products by "Price (high to low)"
    Then first product should be "Sauce Labs Fleece Jacket"
    And first product price should be "$49.99"
    And last product should be "Sauce Labs Onesie"
    And last product price should be "$7.99"

  # Sorting - Verify Order
  Scenario: Verify complete order after sorting A to Z
    When user sorts products by "Name (A to Z)"
    Then products should be in order:
      | Sauce Labs Backpack               |
      | Sauce Labs Bike Light             |
      | Sauce Labs Bolt T-Shirt           |
      | Sauce Labs Fleece Jacket          |
      | Sauce Labs Onesie                 |
      | Test.allTheThings() T-Shirt (Red) |

  Scenario: Verify complete order after sorting Z to A
    When user sorts products by "Name (Z to A)"
    Then products should be in order:
      | Test.allTheThings() T-Shirt (Red) |
      | Sauce Labs Onesie                 |
      | Sauce Labs Fleece Jacket          |
      | Sauce Labs Bolt T-Shirt           |
      | Sauce Labs Bike Light             |
      | Sauce Labs Backpack               |

  # Product Detail Page
  Scenario: View Sauce Labs Backpack details
    When user clicks on "Sauce Labs Backpack"
    Then user should see product detail page
    And product name should be "Sauce Labs Backpack"
    And product price should be "$29.99"
    And product description should be visible
    And product image should be visible
    And user should see add to cart button
    And user should see back to products button

  Scenario: View Sauce Labs Bike Light details
    When user clicks on "Sauce Labs Bike Light"
    Then product name should be "Sauce Labs Bike Light"
    And product price should be "$9.99"

  Scenario: View Sauce Labs Fleece Jacket details
    When user clicks on "Sauce Labs Fleece Jacket"
    Then product name should be "Sauce Labs Fleece Jacket"
    And product price should be "$49.99"

  # Navigation from Product Detail
  Scenario: Navigate back to products using back button
    When user clicks on "Sauce Labs Backpack"
    And user clicks back to products
    Then user should be on inventory page
    And user should see 6 products on inventory page

  Scenario: Navigate to cart from product detail page
    When user clicks on "Sauce Labs Backpack"
    And user clicks on cart icon
    Then user should be on cart page

  # Sorting Persistence
  Scenario: Sort selection persists after viewing product detail
    When user sorts products by "Price (high to low)"
    And user clicks on "Sauce Labs Fleece Jacket"
    And user clicks back to products
    Then first product should be "Sauce Labs Fleece Jacket"

  # Menu Navigation
  Scenario: Open sidebar menu
    When user opens sidebar menu
    Then sidebar menu should be visible
    And menu should have "All Items" option
    And menu should have "About" option
    And menu should have "Logout" option
    And menu should have "Reset App State" option

  Scenario: Close sidebar menu
    When user opens sidebar menu
    And user closes sidebar menu
    Then sidebar menu should not be visible

  Scenario: Navigate to All Items from menu
    When user clicks on cart icon
    And user opens sidebar menu
    And user clicks "All Items" in menu
    Then user should be on inventory page

  Scenario: Logout from menu
    When user opens sidebar menu
    And user clicks "Logout" in menu
    Then user should be on login page

  Scenario: Reset app state from menu
    Given user adds "Sauce Labs Backpack" to cart
    When user opens sidebar menu
    And user clicks "Reset App State" in menu
    Then cart badge should not be visible

  # Footer
  Scenario: Footer links are visible
    Then twitter link should be visible
    And facebook link should be visible
    And linkedin link should be visible

  Scenario: Footer copyright is visible
    Then footer copyright should contain "Sauce Labs"
