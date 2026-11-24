/**
 * Playwright test suite (TypeScript) corresponding to tests/ui_test/ui_test.robot.
 * Covers UI smoke and interaction tests for the multilingual automation sample.
 */
import { test, expect } from '@playwright/test';

const BASE_URL = process.env.BASE_URL || 'https://qatestjob.yojeanchang.workers.dev';
const UI_URL = process.env.UI_URL || `${BASE_URL}?lang=en`;

const CONTACT_ELEMENTS = [
  '#name',
  '#email',
  '#topic',
  '#message',
  '#subscribe',
  '[data-testid="contact-submit"]',
  '#form-status',
];

const LOGIN_ELEMENTS = [
  '#username',
  '#password',
  '#show-password',
  '[data-testid="login-submit"]',
  '#forgot-button',
  '#login-status',
  '#details-toggle',
];

test.beforeEach(async ({ page }) => {
  await page.goto(UI_URL);
});

test('Page Opens With Expected Title', async ({ page }) => {
  await expect(page).toHaveTitle('Automation Practice Page');
});

test('Button Section Has Three Visible Buttons And Behaves Correctly', async ({ page }) => {
  const primaryBtn = page.locator('[data-testid="action-primary"]');
  const secondaryBtn = page.locator('[data-testid="action-secondary"]');
  const resetBtn = page.locator('[data-testid="action-reset"]');

  await expect(primaryBtn).toBeVisible();
  await expect(secondaryBtn).toBeVisible();
  await expect(resetBtn).toBeVisible();

  await expect(page.locator('#buttons button')).toHaveCount(3);

  const heading = page.locator('#buttons h2');
  const initialHeadingColor = await heading.evaluate((el) => window.getComputedStyle(el).color);

  await primaryBtn.click();
  await expect(page.locator('#button-status')).toHaveText('Button clicked successfully.');

  await secondaryBtn.click();
  await expect(page.locator('#button-status')).toHaveText('The page accent changed.');
  const changedHeadingColor = await heading.evaluate((el) => window.getComputedStyle(el).color);
  expect(changedHeadingColor).not.toBe(initialHeadingColor);

  await page.locator('#section-navigation [data-section="forms"]').click();
  await page.locator('#name').fill('Sample User');
  await page.locator('#email').fill('sample@example.com');

  await page.locator('#section-navigation [data-section="login"]').click();
  await page.locator('#username').fill('sample-user');
  await page.locator('#password').fill('demo-password');
  await page.locator('#details-toggle').check();
  await expect(page.locator('#details-panel')).toBeVisible();

  await page.locator('#section-navigation [data-section="buttons"]').click();
  await resetBtn.click();
  await expect(page.locator('#button-status')).toHaveText('The page has been reset.');
  const resetHeadingColor = await heading.evaluate((el) => window.getComputedStyle(el).color);
  expect(resetHeadingColor).toBe(initialHeadingColor);

  await expect(page.locator('#name')).toHaveValue('');
  await expect(page.locator('#email')).toHaveValue('');
  await expect(page.locator('#username')).toHaveValue('');
  await expect(page.locator('#password')).toHaveValue('');
  await expect(page.locator('#details-panel')).toBeHidden();
});

test('Navigation Switches Between Sections', async ({ page }) => {
  await page.locator('#section-navigation [data-section="forms"]').click();
  await expect(page.locator('#forms')).toBeVisible();
  await expect(page.locator('#buttons')).toBeHidden();
  await expect(page.locator('#section-navigation [aria-current="page"]')).toHaveText('Forms');

  await page.locator('#section-navigation [data-section="login"]').click();
  await expect(page.locator('#login')).toBeVisible();
  await expect(page.locator('#forms')).toBeHidden();
});

test('Language Popup Offers English Japanese And Traditional Chinese', async ({ page }) => {
  await page.locator('#language-switcher summary').click();
  await expect(page.locator('.language-menu [data-lang="en"]')).toBeVisible();
  await expect(page.locator('.language-menu [data-lang="ja"]')).toBeVisible();
  await expect(page.locator('.language-menu [data-lang="zh"]')).toBeVisible();
  const zhOption = page.locator('.language-menu [data-lang="zh"]');
  await expect(zhOption).toContainText('繁體中文');
});

test('Contact Form Shows All Controls', async ({ page }) => {
  await page.locator('#section-navigation [data-section="forms"]').click();
  await expect(page.locator('#forms')).toBeVisible();

  for (const selector of CONTACT_ELEMENTS) {
    await expect(page.locator(selector)).toBeVisible();
  }

  await expect(page.locator('label[for="name"]')).toHaveText('Name');
  await expect(page.locator('label[for="email"]')).toHaveText('Email address');
  await expect(page.locator('label[for="topic"]')).toHaveText('Topic');
  await expect(page.locator('label[for="message"]')).toHaveText('Message');
});

test('Login Panel Shows All Controls And Expandable Fields', async ({ page }) => {
  await page.locator('#section-navigation [data-section="login"]').click();
  await expect(page.locator('#login')).toBeVisible();

  for (const selector of LOGIN_ELEMENTS) {
    await expect(page.locator(selector)).toBeVisible();
  }

  await expect(page.locator('label[for="username"]')).toHaveText('Username');
  await expect(page.locator('label[for="password"]')).toHaveText('Password');
  await expect(page.locator('#details-panel')).toBeHidden();

  await page.locator('#details-toggle').check();
  await expect(page.locator('#details-panel')).toBeVisible();
  await expect(page.locator('#favorite-color')).toBeVisible();
  await expect(page.locator('input[name="experience"][value="beginner"]')).toBeVisible();
  await expect(page.locator('input[name="experience"][value="experienced"]')).toBeVisible();
});

test('Drag And Drop Updates Drop Area Status', async ({ page }) => {
  await page.locator('#section-navigation [data-section="drag-drop"]').click();
  await expect(page.locator('#drag-drop')).toBeVisible();
  await expect(page.locator('#drop-status')).toHaveText('No item selected');

  await page.locator('[data-testid="drag-item-alpha"]').dragTo(page.locator('[data-testid="drop-zone"]'));
  await expect(page.locator('#dropped-item')).toHaveText('First item');
  await expect(page.locator('#drop-status')).toHaveText('Dropped item - First item');
});
