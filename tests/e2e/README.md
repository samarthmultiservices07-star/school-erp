# Playwright E2E Tests for School & College ERP

## Prerequisites

1. Install Node.js (v18+)
2. Install Flutter SDK and add to PATH
3. Chrome browser installed

## Setup

```bash
cd /data/user/0/ai.antigem/files/home/school erp

# Install Node dependencies
npm install

# Install Playwright browsers
npx playwright install
```

## Running the Flutter Web App

Start the Flutter web server in one terminal:

```bash
flutter run -d chrome --web-port 8080
```

The app will be available at `http://localhost:8080`.

## Running E2E Tests

```bash
# Run all tests (headed browser)
npx playwright test --headed

# Run specific test file
npx playwright test tests/e2e/app.e2e.ts --headed

# Run with debug mode
npx playwright test --debug

# View HTML report after running
npx playwright show-report
```

## Test Coverage

| Test Suite | What it covers |
|------------|---------------|
| Landing Page | Brand title, sign-in button, feature chips, navigation to login |
| Login Screen | Form fields, validation errors (empty mobile, short password) |
| Module Navigation | Students, Fees, Attendance routes (requires valid user in DB) |
| Responsive Layout | Desktop (1280x800), Tablet (768x1024), Mobile (375x812) |

## Writing New Tests

Add new test files in `tests/e2e/` following the pattern in `app.e2e.ts`.

Reuse helpers from `tests/e2e/helpers.ts`:
- `LoginHelper` — login form interactions
- `NavigationHelper` — module navigation
- `waitForFlutter()` — wait for Flutter hydration

## CI Integration

Add to `.github/workflows/e2e.yml`:

```yaml
name: E2E Tests
on: [push, pull_request]
jobs:
  test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      - uses: actions/setup-node@v3
        with: { node-version: '18' }
      - run: npm install
      - run: npx playwright install --with-deps
      - run: npm run test
```
