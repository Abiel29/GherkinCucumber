const { Given, When, Then } = require('@cucumber/cucumber');
const { expect } = require('@playwright/test');

// Helper function to get product ID
function getProductId(productName) {
  return productName.toLowerCase()
    .replace('sauce labs ', '')
    .replace(/[()]/g, '')
    .replace(/\s+/g, '-');
}

Given('user has {string} in cart', async function (productName) {
  const productId = getProductId(productName);
  await this.page.click(`[data-test="add-to-cart-sauce-labs-${productId}"]`);
});

Given('user goes to cart', async function () {
  await this.page.click('.shopping_cart_link');
});

When('user enters first name {string}', async function (firstName) {
  await this.page.fill('[data-test="firstName"]', firstName);
});

When('user enters last name {string}', async function (lastName) {
  await this.page.fill('[data-test="lastName"]', lastName);
});

When('user enters postal code {string}', async function (postalCode) {
  await this.page.fill('[data-test="postalCode"]', postalCode);
});

When('user enters checkout information {string} {string} {string}', async function (firstName, lastName, postalCode) {
  await this.page.fill('[data-test="firstName"]', firstName);
  await this.page.fill('[data-test="lastName"]', lastName);
  await this.page.fill('[data-test="postalCode"]', postalCode);
});

When('user clicks continue', async function () {
  await this.page.click('[data-test="continue"]');
});

When('user clicks finish', async function () {
  await this.page.click('[data-test="finish"]');
});

When('user clicks cancel on checkout', async function () {
  await this.page.click('[data-test="cancel"]');
});

When('user clicks cancel on overview', async function () {
  await this.page.click('[data-test="cancel"]');
});

When('user clicks back home', async function () {
  await this.page.click('[data-test="back-to-products"]');
});

Then('user should be on checkout step two page', async function () {
  await expect(this.page).toHaveURL(/.*checkout-step-two/);
});

Then('user should see checkout overview', async function () {
  await expect(this.page).toHaveURL(/.*checkout-step-two/);
  await expect(this.page.locator('.summary_info')).toBeVisible();
});

Then('checkout should display {string}', async function (productName) {
  await expect(this.page.locator('.inventory_item_name')).toContainText(productName);
});

Then('checkout should have {int} items', async function (count) {
  const items = this.page.locator('.cart_item');
  await expect(items).toHaveCount(count);
});

Then('item total should be {string}', async function (total) {
  await expect(this.page.locator('.summary_subtotal_label')).toContainText(total);
});

Then('tax should be calculated', async function () {
  await expect(this.page.locator('.summary_tax_label')).toBeVisible();
});

Then('tax should be {string}', async function (tax) {
  await expect(this.page.locator('.summary_tax_label')).toContainText(tax);
});

Then('total should be displayed', async function () {
  await expect(this.page.locator('.summary_total_label')).toBeVisible();
});

Then('total should be {string}', async function (total) {
  await expect(this.page.locator('.summary_total_label')).toContainText(total);
});

Then('payment information should be visible', async function () {
  await expect(this.page.locator('.summary_value_label').first()).toBeVisible();
});

Then('shipping information should be visible', async function () {
  await expect(this.page.locator('.summary_value_label').nth(1)).toBeVisible();
});

Then('user should see order confirmation', async function () {
  await expect(this.page).toHaveURL(/.*checkout-complete/);
  await expect(this.page.locator('.complete-header')).toBeVisible();
});

Then('user should see {string}', async function (message) {
  await expect(this.page.locator('.complete-header')).toHaveText(message);
});

Then('user should see pony express image', async function () {
  await expect(this.page.locator('.pony_express')).toBeVisible();
});

Then('user should see checkout error {string}', async function (errorMessage) {
  const errorElement = this.page.locator('[data-test="error"]');
  await expect(errorElement).toContainText(errorMessage);
});
