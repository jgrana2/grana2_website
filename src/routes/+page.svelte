<script lang="ts">
	import { enhance } from '$app/forms';
	import type { ActionData } from './$types';

	export let form: ActionData;
</script>

<svelte:head>
	<title>grana2.co</title>
</svelte:head>

<main class="min-h-screen bg-white text-gray-900 font-sans">
	<!-- Header -->
	<header class="border-b border-gray-200 py-12 animate-fade-in">
		<div class="container mx-auto px-4 text-center">
			<div class="flex flex-col items-center space-y-6">
				<img
					src="/grana2logo.png"
					alt="Grana2 Logo"
					class="h-20 w-auto animate-slide-up"
				/>
				<div class="space-y-2 animate-slide-up animation-delay-200">
					<h1 class="text-3xl font-light text-gray-900">grana2.co</h1>
					<p class="text-base text-gray-600 max-w-md mx-auto">
						Building AI, IoT, and Financial Platforms
					</p>
				</div>
			</div>
		</div>
	</header>

	<!-- Products Section -->
	<section class="py-16 bg-gray-50 animate-fade-in animation-delay-400">
		<div class="container mx-auto px-4">
			<div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-8 max-w-6xl mx-auto">
				<!-- PaySub -->
				<div class="border-b border-gray-200 pb-6 group">
					<h2 class="text-lg font-medium mb-3 text-gray-900 transition-colors duration-200">PaySub</h2>
					<p class="text-sm text-gray-600 mb-4 leading-relaxed transition-colors duration-200">AI-powered Billing & API</p>
					<a href="#!" class="text-gray-900 hover:text-gray-600 text-sm font-medium transition-all duration-300 ease-in-out hover:translate-x-1 inline-flex items-center">
						<span class="transition-transform duration-300 group-hover:translate-x-1 mr-2">→</span> paysub.
					</a>
				</div>

				<!-- Horizon Medical -->
				<div class="border-b border-gray-200 pb-6 group">
					<h2 class="text-lg font-medium mb-3 text-gray-900 transition-colors duration-200">Horizon Medical</h2>
					<p class="text-sm text-gray-600 mb-4 leading-relaxed transition-colors duration-200">
						IoT Healthcare Devices Cloud ECG & AI Analysis
					</p>
					<a href="#!" class="text-gray-900 hover:text-gray-600 text-sm font-medium transition-all duration-300 ease-in-out hover:translate-x-1 inline-flex items-center">
						<span class="transition-transform duration-300 group-hover:translate-x-1 mr-2">→</span> horizon.
					</a>
				</div>

				<!-- ContextoNote -->
				<div class="border-b border-gray-200 pb-6 group">
					<h2 class="text-lg font-medium mb-3 text-gray-900 transition-colors duration-200">ContextoNote</h2>
					<p class="text-sm text-gray-600 mb-4 leading-relaxed transition-colors duration-200">Knowledge AI</p>
					<a href="#!" class="text-gray-900 hover:text-gray-600 text-sm font-medium transition-all duration-300 ease-in-out hover:translate-x-1 inline-flex items-center">
						<span class="transition-transform duration-300 group-hover:translate-x-1 mr-2">→</span> contexto.
					</a>
				</div>

				<!-- DocVerify AI -->
				<div class="border-b border-gray-200 pb-6 group">
					<h2 class="text-lg font-medium mb-3 text-gray-900 transition-colors duration-200">DocVerify AI</h2>
					<p class="text-sm text-gray-600 mb-4 leading-relaxed transition-colors duration-200">
						Intelligent Document Verification & Compliance
					</p>
					<a href="#!" class="text-gray-900 hover:text-gray-600 text-sm font-medium transition-all duration-300 ease-in-out hover:translate-x-1 inline-flex items-center">
						<span class="transition-transform duration-300 group-hover:translate-x-1 mr-2">→</span> docverify.
					</a>
				</div>

				<!-- Search AI -->
				<div class="border-b border-gray-200 pb-6 group">
					<h2 class="text-lg font-medium mb-3 text-gray-900 transition-colors duration-200">Search AI</h2>
					<p class="text-sm text-gray-600 mb-4 leading-relaxed transition-colors duration-200">
						Web + Twitter Summarization
					</p>
					<a href="#!" class="text-gray-900 hover:text-gray-600 text-sm font-medium transition-all duration-300 ease-in-out hover:translate-x-1 inline-flex items-center">
						<span class="transition-transform duration-300 group-hover:translate-x-1 mr-2">→</span> search.
					</a>
				</div>

				<!-- API Docs -->
				<div class="border-b border-gray-200 pb-6 group">
					<h2 class="text-lg font-medium mb-3 text-gray-900 transition-colors duration-200">API Docs</h2>
					<p class="text-sm text-gray-600 mb-4 leading-relaxed transition-colors duration-200">Developers & Endpoints</p>
					<a href="#!" class="text-gray-900 hover:text-gray-600 text-sm font-medium transition-all duration-300 ease-in-out hover:translate-x-1 inline-flex items-center">
						<span class="transition-transform duration-300 group-hover:translate-x-1 mr-2">→</span> api.
					</a>
				</div>
			</div>
		</div>
	</section>

	<!-- Contact Section -->
	<section class="py-16 bg-white animate-fade-in animation-delay-600">
		<div class="container mx-auto px-4 max-w-md">
			<h2 class="text-2xl font-light text-center mb-12 text-gray-900 animate-slide-up animation-delay-800">Contact Us</h2>
			<form method="POST" use:enhance class="space-y-8">
				<div class="space-y-2">
					<label for="name" class="block text-sm font-medium text-gray-700 transition-colors duration-200">Name</label>
					<input
						type="text"
						name="name"
						id="name"
						class="block w-full border-0 border-b border-gray-300 bg-transparent px-0 py-2 text-gray-900 placeholder-gray-400 focus:border-gray-900 focus:ring-0 sm:text-sm transition-all duration-300 ease-in-out focus:placeholder-gray-300"
						placeholder="Your name"
						required
					/>
				</div>
				<div class="space-y-2">
					<label for="email" class="block text-sm font-medium text-gray-700 transition-colors duration-200">Email</label>
					<input
						type="email"
						name="email"
						id="email"
						class="block w-full border-0 border-b border-gray-300 bg-transparent px-0 py-2 text-gray-900 placeholder-gray-400 focus:border-gray-900 focus:ring-0 sm:text-sm transition-all duration-300 ease-in-out focus:placeholder-gray-300"
						placeholder="your@email.com"
						required
					/>
				</div>
				<div class="space-y-2">
					<label for="message" class="block text-sm font-medium text-gray-700 transition-colors duration-200">Message</label>
					<textarea
						id="message"
						name="message"
						rows="4"
						class="block w-full border-0 border-b border-gray-300 bg-transparent px-0 py-2 text-gray-900 placeholder-gray-400 focus:border-gray-900 focus:ring-0 sm:text-sm resize-none transition-all duration-300 ease-in-out focus:placeholder-gray-300"
						placeholder="Your message..."
						required
					></textarea>
				</div>
				<div class="pt-4">
					<button
						type="submit"
						class="w-full bg-gray-900 text-white py-3 px-6 text-sm font-medium hover:bg-gray-800 focus:outline-none focus:ring-2 focus:ring-gray-900 focus:ring-offset-2 transition-all duration-300 ease-in-out hover:shadow-lg hover:-translate-y-0.5 active:translate-y-0"
					>
						Send Message
					</button>
				</div>
				{#if form?.success}
				<p class="text-center text-sm text-gray-600 mt-4">
					Thank you for your message! We will get back to you shortly.
				</p>
				{/if}
				{#if form?.error}
				<p class="text-center text-sm text-red-600 mt-4">
					{form.error}
				</p>
				{/if}
			</form>
		</div>
	</section>

	<!-- Footer -->
	<footer class="border-t border-gray-200 py-12 bg-white">
		<div class="container mx-auto px-4 text-center">
			<p class="text-sm text-gray-600">
				© 2025 grana2.co. All rights reserved.
			</p>
		</div>
	</footer>
</main>
