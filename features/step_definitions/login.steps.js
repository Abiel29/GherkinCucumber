const { Given, When, Then } = require('@cucumber/cucumber');
const { expect } = require('@playwright/test');

Given('user is on SauceDemo login page', async function () {
  await this.page.goto('https://www.saucedemo.com');
  await expect(this.page.locator('.login_logo')).toBeVisible();
});

Given('user is logged in to SauceDemo', async function () {
  await this.page.goto('https://www.saucedemo.com');
  await this.page.fill('#user-name', 'standard_user');
  await this.page.fill('#password', 'secret_sauce');
  await this.page.click('#login-button');
  await expect(this.page).toHaveURL(/.*inventory/);
});

When('user enters username {string}', async function (username) {
  await this.page.fill('#user-name', username);
});

When('user enters password {string}', async function (password) {
  await this.page.fill('#password', password);
});

When('user clicks login button', async function () {
  await this.page.click('#login-button');
});

When('user closes error message', async function () {
  await this.page.click('.error-button');
});

When('user refreshes the page', async function () {
  await this.page.reload();
});

Then('user should be on inventory page', async function () {
  await expect(this.page).toHaveURL(/.*inventory/);
});

Then('user should be on login page', async function () {
  await expect(this.page).toHaveURL('https://www.saucedemo.com/');
});

Then('user should remain on login page', async function () {
  await expect(this.page).toHaveURL('https://www.saucedemo.com/');
});

Then('user should see products list', async function () {
  await expect(this.page.locator('.inventory_list')).toBeVisible();
});

Then('user should see error {string}', async function (errorMessage) {
  const errorElement = this.page.locator('[data-test="error"]');
  await expect(errorElement).toContainText(errorMessage);
});

Then('error message should not be visible', async function () {
  await expect(this.page.locator('[data-test="error"]')).not.toBeVisible();
});

Then('page title should be {string}', async function (title) {
  await expect(this.page).toHaveTitle(title);
});

Then('username field should be visible', async function () {
  await expect(this.page.locator('#user-name')).toBeVisible();
});

Then('password field should be visible', async function () {
  await expect(this.page.locator('#password')).toBeVisible();
});

Then('login button should be visible', async function () {
  await expect(this.page.locator('#login-button')).toBeVisible();
});

Then('login logo should be visible', async function () {
  await expect(this.page.locator('.login_logo')).toBeVisible();
});
