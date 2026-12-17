# Entire Steps — the complete Claude Code skill library

**141 agent skills, organized into 11 categories** — video production,
YouTube channel operations, marketing, sales, business ops, design, and
Claude Code tooling. Includes skills written in our own sessions plus the
best open-source skills found on GitHub (all credited in
[docs/ATTRIBUTION.md](docs/ATTRIBUTION.md)).

## Install (any Mac)

```bash
git clone https://github.com/krishnaglj/entire-steps.git
bash entire-steps/install.sh
```

Then start a new Claude Code session. The installer flattens every skill
into `~/.claude/skills/`, which is where Claude Code looks.

## Layout

```
skills/
├── 00-hub/                  entire-steps-hub — the router skill
├── 01-video-production/     cinematic-film, HyperFrames ×6, media pipelines (9)
├── 02-youtube-channel/      yt-script…yt-viral + yt-video-publish (12)
├── 03-mac-automation/       mac-computer-use (1)
├── 04-marketing-seo/        ads, SEO, analytics, CRO (19)
├── 05-marketing-strategy/   campaigns, brand, growth (24)
├── 06-content-copywriting/  copy, social, email, PR, sms (19)
├── 07-sales-crm/            prospecting, outreach, pipeline (12)
├── 08-business-ops-finance/ invoicing, payroll, hiring, ops (26)
├── 09-design-creative/      canvas, themes, critique (8)
└── 10-claude-code-tooling/  skill-creator, mcp-builder, testing, intake-questions (10)
docs/
├── INVENTORY.md             every skill, one line each
├── LESSONS.md               what we learned building all this
└── ATTRIBUTION.md           sources, licenses, and the custom-four
```

## The custom four

Everything else is credited third-party work. These four were written in
our own sessions and are the most opinionated part of the library:

1. **entire-steps-hub** — routes any task to the right skill
2. **yt-video-publish** — end-to-end YouTube pipeline incl. Studio automation
3. **mac-computer-use** — free local screen control (screencapture + cliclick)
4. **media-understanding** — watch/listen/transcribe everything, all local

## Custom-only mode

Want just our four skills? They're isolated under `00-hub`,
`02-youtube-channel/yt-video-publish`, `03-mac-automation`, and
`01-video-production/media-understanding`.

## Notes

- No credentials, API keys, or customer data anywhere (scanned 2026-12-16).
- Skills load automatically; the hub skill activates when you ask
  "which skill should do this" or start any task.
- `intake-questions` activates on every task: Claude asks the clarifying
  questions before building, never after.