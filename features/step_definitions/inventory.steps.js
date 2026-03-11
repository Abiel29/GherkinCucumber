const { When, Then } = require('@cucumber/cucumber');
const { expect } = require('@playwright/test');

Then('user should see {int} products on inventory page', async function (count) {
  const products = this.page.locator('.inventory_item');
  await expect(products).toHaveCount(count);
});

Then('all products should have images', async function () {
  const images = this.page.locator('.inventory_item_img');
  await expect(images).toHaveCount(6);
});

Then('all products should have names', async function () {
  const names = this.page.locator('.inventory_item_name');
  await expect(names).toHaveCount(6);
});

Then('all products should have descriptions', async function () {
  const descriptions = this.page.locator('.inventory_item_desc');
  await expect(descriptions).toHaveCount(6);
});

Then('all products should have prices', async function () {
  const prices = this.page.locator('.inventory_item_price');
  await expect(prices).toHaveCount(6);
});

Then('all products should have add to cart button', async function () {
  const buttons = this.page.locator('.btn_inventory');
  await expect(buttons).toHaveCount(6);
});

Then('product {string} should have price {string}', async function (productName, price) {
  const product = this.page.locator('.inventory_item').filter({ hasText: productName });
  await expect(product.locator('.inventory_item_price')).toHaveText(price);
});

Then('product {string} should be visible', async function (productName) {
  await expect(this.page.locator('.inventory_item_name', { hasText: productName })).toBeVisible();
});

When('user sorts products by {string}', async function (sortOption) {
  await this.page.selectOption('.product_sort_container', { label: sortOption });
});

Then('first product should be {string}', async function (productName) {
  const firstProduct = this.page.locator('.inventory_item_name').first();
  await expect(firstProduct).toHaveText(productName);
});

Then('last product should be {string}', async function (productName) {
  const lastProduct = this.page.locator('.inventory_item_name').last();
  await expect(lastProduct).toHaveText(productName);
});

Then('first product price should be {string}', async function (price) {
  const firstPrice = this.page.locator('.inventory_item_price').first();
  await expect(firstPrice).toHaveText(price);
});

Then('last product price should be {string}', async function (price) {
  const lastPrice = this.page.locator('.inventory_item_price').last();
  await expect(lastPrice).toHaveText(price);
});

Then('products should be in order:', async function (dataTable) {
  const expectedOrder = dataTable.raw().flat();
  const productNames = await this.page.locator('.inventory_item_name').allTextContents();
  expect(productNames).toEqual(expectedOrder);
});

When('user clicks on {string}', async function (productName) {
  await this.page.click(`.inventory_item_name:has-text("${productName}")`);
});

Then('user should see product detail page', async function () {
  await expect(this.page.locator('.inventory_details')).toBeVisible();
});

Then('product name should be {string}', async function (name) {
  await expect(this.page.locator('.inventory_details_name')).toHaveText(name);
});

Then('product price should be {string}', async function (price) {
  await expect(this.page.locator('.inventory_details_price')).toHaveText(price);
});

Then('product description should be visible', async function () {
  await expect(this.page.locator('.inventory_details_desc')).toBeVisible();
});

Then('product image should be visible', async function () {
  await expect(this.page.locator('.inventory_details_img')).toBeVisible();
});

Then('user should see add to cart button', async function () {
  await expect(this.page.locator('[data-test^="add-to-cart"]')).toBeVisible();
});

Then('user should see back to products button', async function () {
  await expect(this.page.locator('[data-test="back-to-products"]')).toBeVisible();
});

When('user clicks back to products', async function () {
  await this.page.click('[data-test="back-to-products"]');
});

// Menu steps
When('user opens sidebar menu', async function () {
  await this.page.click('#react-burger-menu-btn');
});

When('user closes sidebar menu', async function () {
  await this.page.click('#react-burger-cross-btn');
});

When('user clicks {string} in menu', async function (menuItem) {
  const menuMap = {
    'All Items': 'inventory',
    'About': 'about',
    'Logout': 'logout',
    'Reset App State': 'reset'
  };
  await this.page.click(`#${menuMap[menuItem]}_sidebar_link`);
});

Then('sidebar menu should be visible', async function () {
  await expect(this.page.locator('.bm-menu-wrap')).toBeVisible();
});

Then('sidebar menu should not be visible', async function () {
  await expect(this.page.locator('.bm-menu-wrap')).toHaveAttribute('aria-hidden', 'true');
});

Then('menu should have {string} option', async function (option) {
  await expect(this.page.locator('.bm-item-list')).toContainText(option);
});

// Footer steps
Then('twitter link should be visible', async function () {
  await expect(this.page.locator('[data-test="social-twitter"]')).toBeVisible();
});

Then('facebook link should be visible', async function () {
  await expect(this.page.locator('[data-test="social-facebook"]')).toBeVisible();
});

Then('linkedin link should be visible', async function () {
  await expect(this.page.locator('[data-test="social-linkedin"]')).toBeVisible();
});

Then('footer copyright should contain {string}', async function (text) {
  await expect(this.page.locator('.footer_copy')).toContainText(text);
});
