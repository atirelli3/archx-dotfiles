import { parse } from "shell-quote";

export interface Risk {
	reasons: string[];
	/** Blocked even while bash-guard is off. */
	catastrophic: boolean;
}

type Rule = [pattern: RegExp, reason: string, catastrophic?: "catastrophic"];

/** Matched against one simple command, with wrappers, paths and git's global options removed. */
const COMMAND_RULES: Rule[] = [
	[/^rm\b.* (-\w*[rR]|--recursive)/, "deletes folders recursively", "catastrophic"],
	[/^(rm|rmdir|unlink|shred|truncate)\b/, "deletes or empties files"],
	[/^find\b.* (-delete\b|-(exec|execdir|ok|okdir) (\S*\/)?rm\b)/, "deletes every file it finds"],
	[/^(mv|cp)\b.* (-\w*f|--force)/, "overwrites files without asking"],
	[/^(chmod|chown)\b.* (-\w*R|--recursive)/, "changes permissions recursively"],

	[/^(sudo|doas|su|pkexec)\b/, "runs as another user", "catastrophic"],
	[/^(shutdown|reboot|poweroff|halt)\b/, "powers the machine off", "catastrophic"],
	[/^systemctl\b.* (stop|disable|mask|poweroff|reboot)\b/, "stops a service or the machine"],
	[/^(kill|pkill|killall)\b/, "ends processes"],
	[/^(mkfs|newfs)|^(wipefs|parted|s?fdisk|c?gdisk|sgdisk|cryptsetup|zpool|diskutil|(pv|vg|lv)(create|remove))\b/, "changes disks", "catastrophic"],
	[/^dd\b.* of=/, "writes raw data", "catastrophic"],

	[/^git push\b.* (-\w*f|--force|--delete|--mirror|\+\S)/, "rewrites or deletes remote history", "catastrophic"],
	[/^git push\b/, "publishes commits"],
	[/^git reset\b.* --hard\b/, "discards uncommitted work", "catastrophic"],
	[/^git clean\b.* (-\w*f|--force)/, "deletes untracked files", "catastrophic"],
	[/^git (reflog expire|gc\b.* --prune)/, "removes git's recovery history", "catastrophic"],
	[/^git (checkout|restore)\b.* (\.|--|-f|--force|--source\S*)( |$)/, "can overwrite uncommitted work"],
	[/^git (rm\b|branch\b.* -D\b|stash (drop|clear)\b)/, "deletes files, a branch or stashed work"],

	[/^kubectl delete\b/, "deletes cluster resources", "catastrophic"],
	[/^(terraform|tofu) destroy\b/, "destroys infrastructure", "catastrophic"],
	[/^aws s3 (rm\b.* --recursive|rb\b)/, "deletes stored data", "catastrophic"],
	[/^gcloud\b.* delete\b/, "deletes cloud resources", "catastrophic"],
];

/** Matched against the raw text, because these cross command boundaries. */
const TEXT_RULES: Rule[] = [
	[/\b(curl|wget)\b[^\n;]*\|\s*(sudo\s+)?(ba|z|da|fi)?sh\b/, "runs a downloaded script", "catastrophic"],
	[/>\s*\/dev\/(sd|hd|vd|nvme|mmcblk|mapper\/|disk)/, "writes to a raw disk", "catastrophic"],
];

const WRAPPERS = /^(env|command|exec|nohup|time|xargs|rtk)$/;

/** The words of a command without `FOO=1`, `xargs -0 -n 1`, `rtk run --` and similar prefixes. */
function withoutWrappers(words: string[]): string[] {
	let start = 0;
	let wrapped = false;
	for (; start < words.length; start++) {
		const word = words[start];
		if (WRAPPERS.test(word) || (words[start - 1] === "rtk" && /^(run|bypass)$/.test(word))) wrapped = true;
		else if (!/^\w+=/.test(word) && !(wrapped && /^(-|\d+$)/.test(word))) break;
	}
	return words.slice(start);
}

/** `/bin/rm x` becomes `rm x`, and `git -C dir --no-pager push` becomes `git push`. */
function normalize(words: string[]): string {
	const [program = "", ...rest] = withoutWrappers(words);
	const name = program.slice(program.lastIndexOf("/") + 1);
	if (name === "git") while (rest[0]?.startsWith("-")) rest.splice(0, /^-[Cc]$/.test(rest[0]) ? 2 : 1);
	return [name, ...rest].join(" ");
}

/** Split one line into simple commands: the words between `;`, `|`, `&&`, parentheses and so on. */
function simpleCommands(line: string): string[][] {
	const commands: string[][] = [[]];
	for (const token of parse(line)) {
		if (typeof token === "string") commands.at(-1)!.push(token);
		else if ("op" in token && token.op === "glob") commands.at(-1)!.push(token.pattern);
		else if ("op" in token && !/^[<>]|^&?>/.test(token.op)) commands.push([]);
	}
	return commands.filter((words) => words.length > 0);
}

export function analyzeBashCommand(command: string): Risk | null {
	const reasons = new Set<string>();
	let catastrophic = false;
	const apply = (rules: Rule[], text: string) => {
		const hit = rules.find(([pattern]) => pattern.test(text));
		if (!hit) return;
		reasons.add(hit[1]);
		catastrophic ||= hit[2] !== undefined;
	};
	const nested = (script: string) => {
		const risk = analyzeBashCommand(script);
		for (const reason of risk?.reasons ?? []) reasons.add(reason);
		catastrophic ||= risk?.catastrophic ?? false;
	};

	apply(TEXT_RULES, command);
	// shell-quote reads a newline as a space and a comment to the end of the text, so go line by line.
	for (const line of command.replace(/\\\n/g, " ").split("\n")) {
		for (const words of simpleCommands(line)) {
			const text = normalize(words);
			apply(COMMAND_RULES, text);
			const script = /^(?:(?:ba|z|da|fi)?sh\b.*? -\w*c|eval) ([^]+)$/.exec(text);
			if (script) nested(script[1]);
		}
	}
	for (const [, inParens, inBackticks] of command.matchAll(/\$\(([^()]*)\)|`([^`]*)`/g)) {
		nested(inParens ?? inBackticks);
	}

	return reasons.size > 0 ? { reasons: [...reasons], catastrophic } : null;
}
