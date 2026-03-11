const { Given, When, Then } = require('@cucumber/cucumber');
const { expect } = require('@playwright/test');

// Helper function to get product ID
function getProductId(productName) {
  return productName.toLowerCase()
    .replace('sauce labs ', '')
    .replace(/[()]/g, '')
    .replace(/\s+/g, '-');
}

When('user adds {string} to cart', async function (productName) {
  const productId = getProductId(productName);
  await this.page.click(`[data-test="add-to-cart-sauce-labs-${productId}"]`);
});

When('user removes {string} from cart', async function (productName) {
  const productId = getProductId(productName);
  await this.page.click(`[data-test="remove-sauce-labs-${productId}"]`);
});

When('user clicks on cart icon', async function () {
  await this.page.click('.shopping_cart_link');
});

When('user clicks continue shopping', async function () {
  await this.page.click('[data-test="continue-shopping"]');
});

When('user clicks checkout', async function () {
  await this.page.click('[data-test="checkout"]');
});

When('user adds item from detail page', async function () {
  await this.page.click('[data-test^="add-to-cart"]');
});

When('user removes item from detail page', async function () {
  await this.page.click('[data-test^="remove"]');
});

When('user removes item from cart page', async function () {
  await this.page.click('[data-test^="remove"]');
});

When('user removes {string} from cart page', async function (productName) {
  const productId = getProductId(productName);
  await this.page.click(`[data-test="remove-sauce-labs-${productId}"]`);
});

Then('cart badge should show {string}', async function (count) {
  const badge = this.page.locator('.shopping_cart_badge');
  await expect(badge).toHaveText(count);
});

Then('cart badge should not be visible', async function () {
  const badge = this.page.locator('.shopping_cart_badge');
  await expect(badge).not.toBeVisible();
});

Then('{string} button should change to {string}', async function (productName, buttonText) {
  const productId = getProductId(productName);
  if (buttonText === 'Remove') {
    await expect(this.page.locator(`[data-test="remove-sauce-labs-${productId}"]`)).toBeVisible();
  } else {
    await expect(this.page.locator(`[data-test="add-to-cart-sauce-labs-${productId}"]`)).toBeVisible();
  }
});

Then('user should be on cart page', async function () {
  await expect(this.page).toHaveURL(/.*cart/);
});

Then('cart should display {string}', async function (productName) {
  await expect(this.page.locator('.inventory_item_name')).toContainText(productName);
});

Then('cart should have {int} items', async function (count) {
  const items = this.page.locator('.cart_item');
  await expect(items).toHaveCount(count);
});

Then('cart should be empty', async function () {
  const items = this.page.locator('.cart_item');
  await expect(items).toHaveCount(0);
});

Then('item quantity should be {string}', async function (quantity) {
  await expect(this.page.locator('.cart_quantity')).toHaveText(quantity);
});

Then('item price should be {string}', async function (price) {
  await expect(this.page.locator('.inventory_item_price').first()).toContainText(price);
});

Then('item description should be visible', async function () {
  await expect(this.page.locator('.inventory_item_desc').first()).toBeVisible();
});

Then('user should be on checkout step one page', async function () {
  await expect(this.page).toHaveURL(/.*checkout-step-one/);
});
