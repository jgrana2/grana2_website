import { expect, test } from '@playwright/test';

test('contact form submission', async ({ page }) => {
	await page.goto('/');

	await page.fill('input[name="name"]', 'Test User');
	await page.fill('input[name="email"]', 'test@example.com');
	await page.fill('textarea[name="message"]', 'This is a test message.');

	await page.click('button[type="submit"]');

	const successMessage = page.locator('p.text-green-600');
	await expect(successMessage).toHaveText('Thank you for your message! We will get back to you shortly.');
});
