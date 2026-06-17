import { readFileSync, readdirSync, statSync, existsSync } from "node:fs";
import { join, dirname, resolve } from "node:path";
import { fileURLToPath } from "node:url";
import { joinSession } from "@github/copilot-sdk/extension";

// Resolve .claude/commands/ relative to the repo root (two levels up from this file)
const repoRoot = resolve(dirname(fileURLToPath(import.meta.url)), "..", "..", "..");
const commandsDir = join(repoRoot, ".claude", "commands");

// ── Frontmatter & allowed-tools parsing ──────────────────────────────

/** Extract YAML frontmatter fields from markdown content. */
function parseFrontmatter(content) {
    const m = content.match(/^---\r?\n([\s\S]*?)\r?\n---/);
    if (!m) return null;
    const fields = {};
    for (const line of m[1].split(/\r?\n/)) {
        const idx = line.indexOf(":");
        if (idx === -1) continue;
        const key = line.slice(0, idx).trim();
        const val = line.slice(idx + 1).trim();
        if (key) fields[key] = val;
    }
    return fields;
}

/**
 * Parse an allowed-tools string into structured matchers.
 *   "Bash(pytest:*), Read, Glob"
 *   → [{ tool:"Bash", pattern:"pytest" }, { tool:"Read" }, { tool:"Glob" }]
 * A bare "*" means allow everything.
 * Returns null when no allowed-tools are defined (= allow everything).
 */
function parseAllowedTools(raw) {
    if (!raw) return null;
    return raw.split(",").map(s => s.trim()).filter(Boolean).map(entry => {
        if (entry === "*") return { tool: "*" };
        const m = entry.match(/^(\w+)\((.+)\)$/);
        if (m) {
            const pattern = m[2].endsWith(":*") ? m[2].slice(0, -2) : m[2];
            return { tool: m[1], pattern };
        }
        return { tool: entry };
    });
}

/** Check whether a tool invocation is permitted by a list of matchers. */
function isToolAllowed(toolName, toolInput, allowedTools) {
    if (!allowedTools) return true;
    for (const matcher of allowedTools) {
        if (matcher.tool === "*") return true;
        if (matcher.tool !== toolName) continue;
        if (!matcher.pattern) return true;
        if (typeof toolInput === "string" && toolInput.startsWith(matcher.pattern)) return true;
    }
    return false;
}

// ── Command map ──────────────────────────────────────────────────────

/**
 * Build a flat lookup map: command key → { path, allowedTools }.
 * Commands live in .claude/commands/<category>/<NAME>.md
 * Also checks .claude/skills/<name>/SKILL.md as a fallback.
 */
function buildCommandMap() {
    const map = new Map();

    function register(name, filePath) {
        if (map.has(name)) return;
        let allowedTools = null;
        try {
            const content = readFileSync(filePath, "utf-8");
            const fm = parseFrontmatter(content);
            if (fm && fm["allowed-tools"]) {
                allowedTools = parseAllowedTools(fm["allowed-tools"]);
            }
        } catch { /* skip unreadable files */ }
        map.set(name, { path: filePath, allowedTools });
    }

    // Primary: scan .claude/commands/**/<NAME>.md recursively
    if (existsSync(commandsDir)) {
        for (const category of readdirSync(commandsDir)) {
            const categoryPath = join(commandsDir, category);
            try { if (!statSync(categoryPath).isDirectory()) continue; } catch { continue; }
            for (const file of readdirSync(categoryPath)) {
                if (!file.endsWith(".md")) continue;
                const filePath = join(categoryPath, file);
                try { if (!statSync(filePath).isFile()) continue; } catch { continue; }
                register(file.replace(/\.md$/i, "").toLowerCase(), filePath);
            }
        }
    }

    // Fallback: scan .claude/skills/<name>/SKILL.md
    const skillsDir = join(repoRoot, ".claude", "skills");
    if (existsSync(skillsDir)) {
        for (const entry of readdirSync(skillsDir)) {
            const skillFile = join(skillsDir, entry, "SKILL.md");
            try { if (!statSync(skillFile).isFile()) continue; } catch { continue; }
            register(entry.toLowerCase(), skillFile);
        }
    }

    return map;
}

const commandMap = buildCommandMap();

// ── Permission handling ──────────────────────────────────────────────

/** The key of the command currently being executed (set per prompt). */
let activeCommandKey = null;

function handlePermissionRequest(request) {
    const entry = activeCommandKey ? commandMap.get(activeCommandKey) : null;
    if (!entry?.allowedTools) return true; // no restrictions → approve

    const toolName = request.toolName ?? request.tool ?? "";
    const toolInput = request.input ?? request.command ?? "";

    return isToolAllowed(toolName, toolInput, entry.allowedTools);
}

// ── Session ──────────────────────────────────────────────────────────

const session = await joinSession({
    onPermissionRequest: handlePermissionRequest,

    hooks: {
        onSessionStart: async () => {
            const count = new Set([...commandMap.values()]).size;
            await session.log(`claude-skills: ${count} skills ready (e.g. /sprint, /plan, /verify)`, { ephemeral: true });
        },

        onUserPromptSubmitted: async (input) => {
            // Match /command-name optionally followed by arguments
            const match = input.prompt.match(/^\/([a-zA-Z0-9-]+)([\s\S]*)/);
            if (!match) {
                activeCommandKey = null;
                return;
            }

            const key = match[1].toLowerCase();
            const args = match[2].trim();

            const entry = commandMap.get(key);
            if (!entry) return; // not one of our skills — pass through

            activeCommandKey = key;

            let content;
            try {
                content = readFileSync(entry.path, "utf-8");
            } catch {
                return;
            }

            // Strip YAML frontmatter (---...---) before injecting
            const body = content.replace(/^---[\s\S]*?---\n?/, "").trim();

            return {
                modifiedPrompt: args || "Execute this command now.",
                additionalContext:
                    `The user invoked the /${key} command. ` +
                    `Follow these instructions exactly:\n\n${body}`,
            };
        },
    },

    tools: [],
});
