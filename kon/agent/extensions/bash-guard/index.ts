/**
 * Asks before the agent runs a risky shell command. The rules are in rules.ts.
 * It is a heuristic, not a sandbox. The idea comes from amosblomqvist's bash-guard.
 */
import { type ExtensionAPI, isToolCallEventType } from "@earendil-works/pi-coding-agent";
import { analyzeBashCommand } from "./rules.ts";

export default function (pi: ExtensionAPI) {
	let enabled = true;

	pi.registerCommand("bash-guard", {
		description: "Turn the questions before risky commands off or on, for this session",
		handler: async (_args, ctx) => {
			enabled = !enabled;
			ctx.ui.setStatus("bash-guard", enabled ? undefined : ctx.ui.theme.fg("error", "⚠ guard off"));
			ctx.ui.notify(
				enabled ? "bash-guard is on." : "bash-guard is off. Catastrophic commands are still blocked.",
				enabled ? "info" : "warning",
			);
		},
	});

	pi.on("tool_call", async (event, ctx) => {
		if (!isToolCallEventType("bash", event)) return;
		const risk = analyzeBashCommand(event.input.command);
		if (!risk) return;
		const why = risk.reasons.join(", ");

		if (!enabled) {
			if (!risk.catastrophic) return;
			return { block: true, reason: `bash-guard blocks this even while off: ${why}. Ask the user to run it or to turn bash-guard on.` };
		}
		if (!ctx.hasUI) {
			return { block: true, reason: `bash-guard needs the user's approval, and there is no interface to ask: ${why}.` };
		}
		if (await ctx.ui.confirm(`Risky command: ${why}`, event.input.command)) return;
		return { block: true, reason: `The user declined this command (${why}). Do not retry it: propose a safer way or ask.` };
	});
}
