import { test, expect } from '@playwright/test';

test.beforeEach(async ({}, testInfo) => {
	testInfo.snapshotSuffix = '';
});

test('Info text', async ({ page }) => {
	await page.goto('http://127.0.0.1:3000');
	const info = await page.locator('#visualize_1-info').innerText();
	await expect(info).toMatchSnapshot('div-info.txt');
});
