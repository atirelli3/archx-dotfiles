import assert from "node:assert/strict";
import { afterEach, test } from "node:test";
import { searchExa } from "../agent/extensions/web-search/exa.ts";

const realFetch = globalThis.fetch;
afterEach(() => {
	globalThis.fetch = realFetch;
});

test("sends the documented request and maps results", async () => {
	let sent: { url: string; init: RequestInit } | undefined;
	globalThis.fetch = async (url, init) => {
		sent = { url: String(url), init: init! };
		return Response.json({
			results: [
				{ title: "A", url: "https://a.dev", highlights: ["one\ntwo", "three"] },
				{ title: null, url: "https://b.dev" },
			],
		});
	};
	const results = await searchExa({ query: "q", site: "https://a.dev/docs", count: 3 }, "key");
	assert.equal(sent!.url, "https://api.exa.ai/search");
	assert.equal(new Headers(sent!.init.headers).get("x-api-key"), "key");
	assert.deepEqual(JSON.parse(String(sent!.init.body)), {
		query: "q",
		numResults: 3,
		includeDomains: ["a.dev/docs"],
		contents: { highlights: true },
	});
	assert.deepEqual(results, [
		{ title: "A", url: "https://a.dev", snippet: "one two … three" },
		{ title: "https://b.dev", url: "https://b.dev", snippet: "" },
	]);
});

test("a rejected key is an error, not an empty result", async () => {
	globalThis.fetch = async () => new Response('{"error":"Invalid API key"}', { status: 401 });
	await assert.rejects(searchExa({ query: "q" }, "bad"), /401.*Invalid API key/);
});
