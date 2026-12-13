# Playwright E2E Tests

## Quick Start

```bash
# 1. Start Flutter web app (in another terminal)
flutter run -d chrome --web-port 8080

# 2. Install Playwright dependencies
npm install

# 3. Install browsers
npx playwright install

# 4. Run tests
npx playwright test --headed
```

## Test Files

- `app.e2e.ts` — Main E2E test suite (landing, login, navigation, responsive)
- `helpers.ts` — Reusable test helpers (LoginHelper, NavigationHelper)

## Configuration

See `playwright.config.ts` — configured for Chromium, Firefox, WebKit with baseURL `http://localhost:8080`.
