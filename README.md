# Portfolio Automation Testing - SauceDemo

Automation testing portfolio menggunakan Cucumber.js + Playwright untuk website [SauceDemo](https://www.saucedemo.com).

## Tech Stack

- **Cucumber.js** - BDD testing framework
- **Gherkin** - Test scenario language
- **Playwright** - Browser automation
- **Node.js** - Runtime

## Test Coverage

| Feature | Scenarios |
|---------|-----------|
| Login | 25+ scenarios (valid users, invalid credentials, empty fields, security tests, UI validation) |
| Inventory | 35+ scenarios (product display, sorting, product details, menu navigation, footer) |
| Cart | 25+ scenarios (add/remove single & multiple items, cart page, navigation, edge cases) |
| Checkout | 25+ scenarios (form validation, overview, price calculations, complete purchase) |

Total: 100+ test scenarios

## Project Structure

```
├── features/
│   ├── login.feature           # Login test scenarios
│   ├── inventory.feature       # Product listing & sorting
│   ├── cart.feature            # Shopping cart management
│   ├── checkout.feature        # Checkout process
│   ├── step_definitions/       # Step implementations
│   └── support/world.js        # Playwright setup
├── reports/                    # Test reports & screenshots
├── cucumber.js                 # Cucumber config
└── package.json
```

## Installation

```bash
npm install
npx playwright install chromium
```

## Running Tests

```bash
# Run all tests
npm test

# Run specific feature
npx cucumber-js features/login.feature

# Run with HTML report
npm run test:report
```

## Test Credentials (SauceDemo)

| Username | Description |
|----------|-------------|
| standard_user | Normal user |
| locked_out_user | Locked account |
| problem_user | User with UI bugs |
| performance_glitch_user | Slow responses |

Password: `secret_sauce`

## Sample Test Output

```gherkin
Feature: SauceDemo Login

  Scenario: Successful login with standard user
    Given user is on SauceDemo login page
    When user enters username "standard_user"
    And user enters password "secret_sauce"
    And user clicks login button
    Then user should be on inventory page
    And user should see products list
```

## Author

[Abiel Aditya Pratama]
