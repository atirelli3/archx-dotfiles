// Must stay at extensions/web-search/index.ts: pi-interactive-subagents loads web_search from this path.
import { readFileSync } from "node:fs";
import type { ExtensionAPI } from "@earendil-works/pi-coding-agent";
import { Type } from "typebox";
import { searchExa } from "./exa.ts";

const AUTH_URL = new URL("./auth.json", import.meta.url);

function loadApiKey(): string {
	let key: unknown;
	try {
		key = JSON.parse(readFileSync(AUTH_URL, "utf8")).exa_api_key;
	} catch (error) {
		throw new Error(`Cannot read the Exa key from ${AUTH_URL.pathname}. Copy auth.example.json there. (${error})`);
	}
	if (typeof key !== "string" || !key) throw new Error(`No exa_api_key in ${AUTH_URL.pathname}`);
	return key;
}

export default function (pi: ExtensionAPI) {
	pi.registerTool({
		name: "web_search",
		label: "Web Search",
		description: "Search the web with Exa. Returns title, URL and the most relevant excerpts of each page.",
		promptSnippet: "Search the web. Use one call per search angle.",
		parameters: Type.Object({
			query: Type.String({ description: "What to find, in natural language", minLength: 1 }),
			site: Type.Optional(Type.String({ description: "Restrict to a domain or path, such as example.com/docs" })),
			count: Type.Optional(Type.Integer({ description: "Number of results (default 5)", minimum: 1, maximum: 10 })),
		}),
		async execute(_toolCallId, params, signal) {
			const results = await searchExa(params, loadApiKey(), signal);
			const text = results.map((r, i) => `${i + 1}. ${r.title}\n   ${r.url}\n   ${r.snippet}`).join("\n\n");
			return {
				content: [{ type: "text" as const, text: text || "No results found." }],
				details: { resultCount: results.length },
			};
		},
	});
}
