import { test, expect } from '@playwright/test';

test.beforeEach(async ({}, testInfo) => {
	testInfo.snapshotSuffix = '';
});

test('full screenshot', async ({ page }) => {
	await page.goto('http://127.0.0.1:3000');
	await expect(page).toHaveScreenshot('homepage.png');
});
