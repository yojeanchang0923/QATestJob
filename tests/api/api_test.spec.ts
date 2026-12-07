/**
 * Playwright test suite (TypeScript) corresponding to tests/api/api_test.robot.
 * Smoke test for the sample page endpoint.
 */
import { test, expect } from '@playwright/test';

const BASE_URL = process.env.BASE_URL || 'https://qatestjob.yojeanchang.workers.dev';

test('GET Sample Domain Returns HTTP 200', async ({ request }) => {
  const response = await request.get(BASE_URL);
  expect(response.status()).toBe(200);
});
