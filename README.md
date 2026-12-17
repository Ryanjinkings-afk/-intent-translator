# Intent Translator

**Speak naturally. Build precisely.**

An always-on instruction layer for coding agents. It guides the agent to interpret what you mean—not just the literal words—before answering or changing a project. No skill activation, slash command, or special prompt is required.

> This release does not intercept keystrokes or rewrite messages in the application UI. It installs persistent instructions that guide the agent to interpret each message automatically.

## Features
- Uses conversation and repository context to infer intent.
- Resolves low-risk ambiguity without interrupting.
- Asks one concise question only when ambiguity materially changes the outcome or creates meaningful risk.
- Keeps internal translation invisible by default.
- Encourages project inspection, minimal changes, and evidence-based verification.
- Installs locally; no telemetry or server component.

## Supported agents
| Agent | Global instruction file |
|---|---|
| OpenAI Codex | `~/.codex/AGENTS.md` |
| Claude Code | `~/.claude/CLAUDE.md` |

## Install

Windows PowerShell:
```powershell
Set-ExecutionPolicy -Scope Process Bypass
.\install.ps1
```

macOS / Linux:
```bash
chmod +x install.sh
./install.sh
```

Restart Codex and Claude Code sessions after installation.

## Uninstall
Windows: ` .\uninstall.ps1 `

macOS/Linux: `./uninstall.sh`

The installer manages a marked block and preserves unrelated text in existing global instruction files. Re-running it updates only that block.

## Limitations
This is an instruction layer, not a model, proxy, browser extension, IDE plugin, or guaranteed prompt-rewriting engine. It cannot override higher-priority instructions or agent limitations. Actual behavior depends on the installed agent and model.

## Official documentation
- [Codex AGENTS.md](https://developers.openai.com/codex/guides/agents-md/)
- [Claude Code memory](https://docs.anthropic.com/en/docs/claude-code/memory)

## License
MIT. See [LICENSE](LICENSE).
