import { BACKEND_URL } from '$app/env/private';
import type { PageServerLoad } from './$types';

export const load: PageServerLoad = async ({ fetch }) => {
	try {
		const response = await fetch(new URL('/api/health', BACKEND_URL), {
			signal: AbortSignal.timeout(3000)
		});
		if (response.ok) {
			const result = await response.json();
			return { connected: result?.status === 'ok' };
		}
	} catch {
		// Render a recoverable connection status when the API is unavailable.
	}

	return { connected: false };
};
