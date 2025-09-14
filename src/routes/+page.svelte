<script lang="ts">
	// No script needed for static page
</script>

<svelte:head>
	<title>grana2.co</title>
</svelte:head>

<main class="min-h-screen bg-white text-gray-900 font-sans">
	<!-- Header -->
	<header class="border-b border-gray-200 py-8">
		<div class="container mx-auto px-4 text-center">
			<div class="flex items-center justify-center space-x-4 mb-4">
				<img
					src="/grana2logo.png"
					alt="Grana2 Logo"
					class="h-16 w-auto"
				/>
				<h1 class="text-2xl font-bold inline">grana2.co</h1>
			</div>
			<p class="text-lg text-gray-600">
				Building AI, IoT, and Financial Platforms
			</p>
		</div>
	</header>

	<!-- Products Section -->
	<section class="py-12">
		<div class="container mx-auto px-4">
			<div
				class="grid grid-cols-1 md:grid-cols-2 gap-8 max-w-4xl mx-auto"
			>
				<!-- PaySub -->
				<div
					class="border border-gray-200 rounded-lg p-6 hover:shadow-lg transition-shadow"
				>
					<h2 class="text-xl font-semibold mb-2">PaySub</h2>
					<p class="text-gray-600 mb-4">AI-powered Billing & API</p>
					<a href="#" class="text-blue-600 hover:underline"
						>→ paysub.</a
					>
				</div>

				<!-- Horizon Medical -->
				<div
					class="border border-gray-200 rounded-lg p-6 hover:shadow-lg transition-shadow"
				>
					<h2 class="text-xl font-semibold mb-2">Horizon Medical</h2>
					<p class="text-gray-600 mb-4">
						IoT Healthcare Devices Cloud ECG & AI Analysis
					</p>
					<a href="#" class="text-blue-600 hover:underline"
						>→ horizon.</a
					>
				</div>

				<!-- ContextoNote -->
				<div
					class="border border-gray-200 rounded-lg p-6 hover:shadow-lg transition-shadow"
				>
					<h2 class="text-xl font-semibold mb-2">ContextoNote</h2>
					<p class="text-gray-600 mb-4">Knowledge AI</p>
					<a href="#" class="text-blue-600 hover:underline"
						>→ contexto.</a
					>
				</div>

				<!-- DocVerify AI -->
				<div
					class="border border-gray-200 rounded-lg p-6 hover:shadow-lg transition-shadow"
				>
					<h2 class="text-xl font-semibold mb-2">DocVerify AI</h2>
					<p class="text-gray-600 mb-4">
						Intelligent Document Verification & Compliance
					</p>
					<a href="#" class="text-blue-600 hover:underline"
						>→ docverify.</a
					>
				</div>

				<!-- Search AI -->
				<div
					class="border border-gray-200 rounded-lg p-6 hover:shadow-lg transition-shadow"
				>
					<h2 class="text-xl font-semibold mb-2">Search AI</h2>
					<p class="text-gray-600 mb-4">
						Web + Twitter Summarization
					</p>
					<a href="#" class="text-blue-600 hover:underline"
						>→ search.</a
					>
				</div>

				<!-- API Docs -->
				<div
					class="border border-gray-200 rounded-lg p-6 hover:shadow-lg transition-shadow"
				>
					<h2 class="text-xl font-semibold mb-2">API Docs</h2>
					<p class="text-gray-600 mb-4">Developers & Endpoints</p>
					<a href="#" class="text-blue-600 hover:underline">→ api.</a>
				</div>
			</div>
		</div>
	</section>

	<!-- Footer -->
	<footer class="border-t border-gray-200 py-6">
		<div class="container mx-auto px-4 text-center">
			<p class="text-sm text-gray-600">
				© 2025 grana2.co | <a href="#" class="hover:underline"
					>Contact</a
				>
				| <a href="#" class="hover:underline">API</a>
			</p>
		</div>
	</footer>
</main>
