# SVN — Signal v Noise

A news abstraction and statistical contextualization agent. Surfaces what is actually happening in the world by cutting through narrative framing and anchoring every event in verified data.

## What It Does

Every story runs through three layers:

| Layer | What it is |
|---|---|
| **SIGNAL** | Original headline / media framing |
| **STRIPPED** | Neutral event classification — no names, no spin |
| **PATTERN** | Statistical context from verified government and academic sources |

## Usage

Activate via `/svn [location]` in bot-ventures. Optionally pass a city/region for local news anchoring.

## Source Hierarchy

1. Government databases (FBI, CDC, BLS, Census, DOJ, WHO, UN, etc.)
2. Academic and research institutions (Pew, RAND, Brookings)
3. Open web — only with user confirmation; always labeled `[UNVERIFIED]`

## Session Flow

- Fetches 10 stories: 2–3 local, 3–4 national, 3–4 global
- Type any number 1–10 to drill deep into a story
- `refresh` for a new digest, `filter [topic]` to narrow, `save` to write to `digests/`
