// E2E Test Helpers for Flutter Web App
// Common actions used across test suites

import { Page, expect } from '@playwright/test';

export class LoginHelper {
  constructor(private page: Page) {}

  async goto() {
    await this.page.goto('/login');
  }

  async login(mobile: string, password: string) {
    await this.page.fill('input[placeholder*="Mobile"]', mobile);
    await this.page.fill('input[placeholder*="Password"]', password);
    await this.page.click('button:has-text("Sign in")');
  }

  async expectLoggedIn() {
    await expect(this.page).not.toHaveURL(/.*\/login/);
  }

  async expectValidationError(message: string) {
    await expect(this.page.locator(`text=${message}`)).toBeVisible();
  }
}

export class NavigationHelper {
  constructor(private page: Page) {}

  async gotoModule(path: string, institutionId = 1) {
    await this.page.goto(`/${path}?inst=${institutionId}`);
  }

  async expectModuleTitle(title: string) {
    await expect(this.page.locator(`text=${title}`)).toBeVisible();
  }

  async clickAddButton() {
    await this.page.click('button:has-text("New")');
  }
}

export async function waitForFlutter(page: Page, ms = 3000) {
  // Flutter web takes time to hydrate; wait for first frame
  await page.waitForTimeout(ms);
}
