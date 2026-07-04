# dotclaude

Personal Claude Code configuration — agents, global rules, and environment setup.
Shared across machines via git.

## Quick Start

```bash
# 1. Clone to home directory
git clone <your-repo-url> ~/dotclaude

# 2. Run setup (creates symlinks to ~/.claude/)
cd ~/dotclaude && bash scripts/setup.sh

# 3. Add to shell profile (.zshrc / .bashrc)
export CLAUDE_CODE_SUBAGENT_MODEL="claude-sonnet-4-5-20250929"

# 4. Install Superpowers plugin (for coding workflows)
claude plugin install superpowers
```

## Structure

```
dotclaude/
├── CLAUDE.md              # Global rules (symlinked to ~/.claude/CLAUDE.md)
├── agents/                # Custom agents (symlinked to ~/.claude/agents/)
│   ├── researcher.md      # General research (Sonnet, read-only)
│   ├── codebase-explorer.md  # Code understanding (Sonnet, read-only)
│   ├── quick-lookup.md    # Fast factual lookups (Haiku, read-only)
│   └── doc-reviewer.md    # Documentation review (Sonnet, read-only)
├── scripts/
│   └── setup.sh           # One-time setup per machine
└── README.md
```

## How It Works

### Three working modes (defined in CLAUDE.md)

| Scenario | Mechanism | Who decides |
|----------|-----------|-------------|
| Research / investigation | Custom subagents (`researcher`, `codebase-explorer`) | CLAUDE.md rules |
| Feature dev / bug fix / refactor | Superpowers plugin skills | Superpowers |
| Large-scale migration / audit | Dynamic Workflows (`ultracode:`) | You, manually |

These are **not mutually exclusive**. Superpowers can coexist with ultracode
when needed. The CLAUDE.md tells the orchestrator which mechanism to reach
for based on the task type.

### Model tiers

| Role | Model | Cost |
|------|-------|------|
| Orchestrator (main session) | Opus | $$$ |
| Most subagents | Sonnet (via `CLAUDE_CODE_SUBAGENT_MODEL`) | $$ |
| Simple lookups | Haiku (via agent frontmatter `model: haiku`) | $ |

### Adding a new agent

Create a markdown file in `agents/`:

```yaml
---
name: my-agent
description: >
  When to use this agent. Be specific — Claude reads this
  to decide when to auto-delegate.
tools: Read, Grep, Glob
model: sonnet
---
You are a [role]. Your job is [task].

## Output format
[Define structure]

## Rules
- Do NOT modify files
- [Other constraints]
```

Commit, push, pull on other machines. The symlink means changes take
effect immediately (no restart needed for file edits; restart only
needed if you create the `agents/` directory for the first time).

## Adding project-specific agents

For agents specific to one repo, put them in that repo's `.claude/agents/`
directory instead. Project-level agents take precedence over user-level
ones if names conflict.
