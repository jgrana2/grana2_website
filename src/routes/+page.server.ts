import type { Actions, RequestEvent } from '@sveltejs/kit';
import { SLACK_WEBHOOK_URL } from '$env/static/private';

export const actions: Actions = {
	default: async ({ request }: { request: RequestEvent['request'] }) => {
		const data = await request.formData();
		const name = data.get('name');
		const email = data.get('email');
		const message = data.get('message');

		if (!name || !email || !message) {
			return { error: 'Please fill out all fields.' };
		}

		if (typeof name !== 'string' || typeof email !== 'string' || typeof message !== 'string') {
			return { error: 'Invalid input.' };
		}

		const slackMessage = {
			text: `*New Contact Form Message*\n\n*Name:* ${name}\n*Email:* ${email}\n*Message:* ${message}`,
		};

		try {
			const response = await fetch(SLACK_WEBHOOK_URL, {
				method: 'POST',
				headers: {
					'Content-Type': 'application/json',
				},
				body: JSON.stringify(slackMessage),
			});

			if (!response.ok) {
				throw new Error(`Slack webhook failed: ${response.status}`);
			}

			return { success: true };
		} catch (error) {
			console.error('Error sending Slack notification:', error);
			return { error: 'There was an error sending your message. Please try again later.' };
		}
	}
};
