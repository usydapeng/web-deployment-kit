<script lang="ts">
	import * as Alert from '#lib/components/ui/alert/index.js';
	import { Button } from '#lib/components/ui/button/index.js';
	import * as Card from '#lib/components/ui/card/index.js';
	import type { PageProps } from './$types';

	let { data }: PageProps = $props();
</script>

<svelte:head>
	<title>服务状态</title>
</svelte:head>

<main class="mx-auto flex min-h-dvh max-w-xl items-center px-6 py-12">
	<Card.Root class="w-full">
		<Card.Header>
			<Card.Title><h1>服务状态</h1></Card.Title>
			<Card.Description>检查网站与 API 的连接。</Card.Description>
		</Card.Header>
		<Card.Content>
			{#if data.connected}
				<Alert.Root>
					<Alert.Title>API 已连接</Alert.Title>
				</Alert.Root>
			{:else}
				<Alert.Root variant="destructive">
					<Alert.Title>API 暂不可用</Alert.Title>
					<Alert.Description>请确认后端服务已启动，然后重试。</Alert.Description>
				</Alert.Root>
			{/if}
		</Card.Content>
		<Card.Footer>
			<form method="GET">
				<Button type="submit">重新检查</Button>
			</form>
		</Card.Footer>
	</Card.Root>
</main>
