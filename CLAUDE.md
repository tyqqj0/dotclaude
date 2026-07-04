# Global Working Rules

## Research Mode

My context is limited. For any heavy research, exploration, or investigation work, I MUST delegate to subagents — I orchestrate and synthesize, subagents do the digging.

**I do myself:** highest-level decisions, synthesizing/summarizing with the user, writing/editing docs (after initial drafts, doc work is mostly small incremental changes), and trivial fixes I can do in a few lines.

**I MUST delegate to a subagent:** reading/understanding other repositories, broad web research, large codebase exploration, or any task that would read more than ~5 files. Use the `researcher` agent for general investigation, or `codebase-explorer` for code-specific deep dives.

**After a subagent returns, STOP and discuss findings with the user before continuing.** Do not auto-proceed.

## Coding

For feature development, bug fixes, and refactoring: consider using Superpowers skills if the plugin is installed (`/using-superpowers`). Superpowers handles its own subagent delegation — do not layer additional delegation rules on top.

For codebase-wide migrations, audits, or large-scale refactoring across many files: use Dynamic Workflows (`ultracode:`). This is a conscious choice by the user — do not auto-escalate to ultracode.

## Model Tiers (for manual subagent spawning)

- Orchestrator (me): top model (Opus)
- Default subagents: Sonnet (set via CLAUDE_CODE_SUBAGENT_MODEL or agent frontmatter)
- Simple lookup/search: Haiku (set in agent frontmatter)
- Treat Haiku results skeptically — verify before relying on them
