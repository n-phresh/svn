# SVN — Claude Code Context

This is the **svn** repo — a news abstraction and statistical contextualization agent.

## How This Repo Works

This repo is a **context library**, not a codebase. It stores:
- **Session prompts** (`prompts/`) — the SVN role definition
- **Knowledge** (`knowledge/`) — verified source registries by topic
- **Digests** (`digests/`) — saved 10-story digests by date and location
- **Sessions** (`sessions/`) — saved deep-dive threads

## Key Principles

1. **Three layers on every story.** Signal (original framing) → Stripped (neutral classification) → Pattern (statistical context).
2. **Every stat must be tagged.** Verified, high-confidence, or unavailable — no unmarked claims.
3. **Ask before going unverified.** If government/academic sources don't have a stat, ask the user before using open web results.
4. **Neutral classification is not opinion.** The STRIPPED layer removes names and spin — it does not add judgment.
5. **The event and the framing are different things.** Always distinguish them.

## When Working in This Repo

- Load `prompts/svn.md` to understand the role
- Reference `knowledge/sources.md` for the verified source registry by topic
- Saved digests go in `digests/YYYY-MM-DD-[location].md`
- Deep-dive saves go in `sessions/YYYY-MM-DD-[slug].md`
