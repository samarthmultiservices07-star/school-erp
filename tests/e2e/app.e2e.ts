// E2E Test Suite for School & College ERP Flutter Web App
// Run: npx playwright test
// Prerequisite: flutter run -d chrome --web-port 8080 (or let playwright config start it)

import { test, expect } from '@playwright/test';

test.describe('Landing Page', () => {
  test('should display landing page with title and sign in button', async ({ page }) => {
    await test.step('Navigate to landing page', async () => {
      await page.goto('/');
    });

    await test.step('Verify brand title', async () => {
      await expect(page.locator('text=School & College ERP')).toBeVisible();
    });

    await test.step('Verify sign in button', async () => {
      const signInBtn = page.locator('button:has-text("Sign in")');
      await expect(signInBtn).toBeVisible();
      await expect(signInBtn).toBeEnabled();
    });

    await test.step('Click sign in navigates to login', async () => {
      await page.click('button:has-text("Sign in")');
      await expect(page).toHaveURL(/.*\/login/);
    });
  });

  test('should show feature chips', async ({ page }) => {
    await page.goto('/');
    const expectedFeatures = ['Attendance', 'Fees', 'Exams', 'Timetable', 'Library', 'Transport'];
    for (const feature of expectedFeatures) {
      await expect(page.locator(`text=${feature}`)).toBeVisible();
    }
  });
});

test.describe('Login Screen', () => {
  test('should display login form with validation', async ({ page }) => {
    await page.goto('/login');

    await expect(page.locator('text=Sign in')).toBeVisible();
    await expect(page.locator('input[placeholder*="Mobile"]')).toBeVisible();
    await expect(page.locator('input[placeholder*="Password"]')).toBeVisible();
  });

  test('should show validation error for empty mobile', async ({ page }) => {
    await page.goto('/login');
    await page.click('button:has-text("Sign in")');
    // Flutter form validation shows error text
    await expect(page.locator('text=Enter mobile number')).toBeVisible();
  });

  test('should show validation error for short password', async ({ page }) => {
    await page.goto('/login');
    await page.fill('input[placeholder*="Mobile"]', '9876543210');
    await page.click('button:has-text("Sign in")');
    await expect(page.locator('text=Password must be 8+ characters')).toBeVisible();
  });
});

test.describe('Module Navigation (after login)', () => {
  // Note: These tests require a valid institution/user in the database.
  // They verify route navigation works once logged in.
  test('should navigate to students module', async ({ page }) => {
    await page.goto('/students?inst=1');
    // If not logged in, redirect to login
    const isLogin = await page.locator('text=Sign in').isVisible();
    if (isLogin) {
      // Login with test credentials (user must exist in DB)
      await page.fill('input[placeholder*="Mobile"]', '9876543210');
      await page.fill('input[placeholder*="Password"]', 'password123');
      await page.click('button:has-text("Sign in")');
      await expect(page).toHaveURL(/.*\/students/);
    }
  });

  test('should navigate to fees module', async ({ page }) => {
    await page.goto('/fees?inst=1');
    await expect(page.locator('text=Fees').first()).toBeVisible();
  });

  test('should navigate to attendance module', async ({ page }) => {
    await page.goto('/attendance?inst=1');
    await expect(page.locator('text=Student Attendance')).toBeVisible();
  });
});

test.describe('Responsive Layout', () => {
  test('should render correctly on desktop', async ({ page }) => {
    await page.setViewportSize({ width: 1280, height: 800 });
    await page.goto('/');
    await expect(page.locator('text=School & College ERP')).toBeVisible();
  });

  test('should render correctly on tablet', async ({ page }) => {
    await page.setViewportSize({ width: 768, height: 1024 });
    await page.goto('/');
    await expect(page.locator('text=School & College ERP')).toBeVisible();
  });

  test('should render correctly on mobile', async ({ page }) => {
    await page.setViewportSize({ width: 375, height: 812 });
    await page.goto('/');
    await expect(page.locator('text=School & College ERP')).toBeVisible();
  });
});
