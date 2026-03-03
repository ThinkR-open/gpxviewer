import { test, expect } from '@playwright/test';

test('Button & alert', async ({ page }) => {
	await page.goto('http://127.0.0.1:3000');
	debugger;
	await page.locator('#upload_1-use_example').click();
	await expect(page.locator('#visualize_1-plot')).toContainText(
		'No GPX data available. Please upload a GPX file or use the example data.',
	);
	await page.locator('#upload_1-use_example').click();
	await expect(page.locator('#visualize_1-plot')).not.toContainText(
		'No GPX data available. Please upload a GPX file or use the example data.',
	);
});
