export interface SearchResult {
	title: string;
	url: string;
	snippet: string;
}

export async function searchExa(
	params: { query: string; site?: string; count?: number },
	apiKey: string,
	signal?: AbortSignal,
): Promise<SearchResult[]> {
	const site = params.site?.trim().replace(/^(site:|https?:\/\/)/i, "").replace(/\/+$/, "");
	const response = await fetch("https://api.exa.ai/search", {
		method: "POST",
		headers: { "content-type": "application/json", "x-api-key": apiKey },
		body: JSON.stringify({
			query: params.query,
			numResults: params.count ?? 5,
			...(site ? { includeDomains: [site] } : {}),
			contents: { highlights: true },
		}),
		signal,
	});
	if (!response.ok) throw new Error(`Exa API ${response.status}: ${(await response.text()).slice(0, 300)}`);

	const data = (await response.json()) as {
		results: Array<{ title?: string | null; url: string; highlights?: string[] }>;
	};
	return data.results.map((r) => ({
		title: r.title || r.url,
		url: r.url,
		snippet: (r.highlights ?? []).join(" … ").replace(/\s+/g, " ").trim(),
	}));
}
