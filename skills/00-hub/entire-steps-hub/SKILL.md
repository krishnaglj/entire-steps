---
name: entire-steps-hub
description: Master router for the Entire Steps skill library — 141 skills across 11 categories (video production, YouTube channel ops, marketing, sales, business ops, design, Claude Code tooling). Use at the start of any task to pick the right skill, or when the user asks "what skills do we have", "which skill should do this", or names a goal without naming a skill. Routes vague build requests ("make me a SaaS for X") to project-kickoff.
---

# Entire Steps Hub

The router for everything installed in `~/.claude/skills`. When a task
arrives, find its category below, pick the matching skill, and read that
skill's own SKILL.md — this hub only routes.

## Category map

| Folder | Count | Use for |
|---|---|---|
| `01-video-production` | 9 | cinematic-film (narrated documentaries from code), HyperFrames bundle (HTML→video composition), media-use / media-understanding (watch, listen, transcribe — all local), reverse-any-video, style-sampling |
| `02-youtube-channel` | 12 | yt-script (hooks + scripts), yt-package (title+thumbnail), yt-plan, yt-seo, yt-shorts, yt-retention, yt-edit, yt-chapters, yt-comment, yt-viral, yt-audit, yt-video-publish (Studio automation) |
| `03-mac-automation` | 1 | mac-computer-use (local cu loop: screencapture + cliclick + AppleScript) |
| `04-marketing-seo` | 19 | ads, SEO/ASO/AI-visibility, analytics, CRO, schema, site architecture |
| `05-marketing-strategy` | 24 | campaigns, positioning, competitive research, growth, brand, content strategy |
| `06-content-copywriting` | 19 | copywriting, editing, social, email, influencer, PR, sms |
| `07-sales-crm` | 12 | prospecting, outreach, leads, pipeline, CRM automation |
| `08-business-ops-finance` | 26 | invoicing, payroll, taxes, hiring, reports, SMB ops |
| `09-design-creative` | 8 | canvas design, themes, art, critique, design systems |
| `10-claude-code-tooling` | 10 | skill-creator, mcp-builder, webapp-testing, accessibility-review, research, project-kickoff, intake-questions |
| `00-hub` | 1 | this router |

## Routing rules

-1. **Every task, first** → `intake-questions`: before routing or building
   anything, scan the request for ambiguity and ask the user the questions
   that could improve the outcome (1% rule). Then route.
0. **Vague build request** (a product/website/app described in one or two
   loose sentences) → `project-kickoff`: research the space first, interview
   the user into a detailed spec, provision skills, then build.
1. **Video work** → `cinematic-film` for narrated documentaries/films;
   HyperFrames skills for HTML-composed motion graphics; always
   `yt-video-publish` for the Studio upload step.
2. **YouTube growth questions** → the narrowest `yt-*` skill; `yt-audit`
   only for whole-channel reviews.
3. **Anything touching the Mac's screen or apps** → `mac-computer-use`
   (delete screenshots afterwards).
4. **Media in, meaning out** (watch/transcribe/read a PDF) →
   `media-understanding` before any cloud option.
5. **Unclear category** → read the candidate skill's description line and
   pick by trigger phrases, not by name.

## House rules

- Local-first, zero paid APIs. Prefer installed local tools.
- Ask before acting: `intake-questions` applies to every task, proactively.
- Watch any rendered video before delivering it.
- New skills go through vetting (read SKILL.md + scripts, scan for network
  calls and exec patterns) before install — and get added to this hub.