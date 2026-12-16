# Lessons Learned — Claude Code on macOS (Dec 2026)

Everything below was earned across real sessions on the Fastware Mac Studio
(Apple M5 Ultra, 96 GB). Technical and workflow lessons only.

## 1. Local speech-to-text (dictation)

- **Handy** (cjpais/Handy, MIT, ~43k★) is the best fully-local dictation app
  on macOS. Hotkey: hold **Option+Space**, speak, release — text is pasted at
  the cursor. Install: `brew install --cask handy`.
- **Best local STT model: Qwen3-ASR 1.7B** — 5.40% avg WER on the HF Open ASR
  Leaderboard (Oct 2026), #1 open model, beats GPT-Transcribe, Apache 2.0,
  30 languages incl. Hindi. No larger open version exists; the "Flash"
  variant is cloud-only (Alibaba DashScope paid API).
- **Parakeet Unified 0.6B** is the speed alternative (~23× realtime),
  6.18% WER, no Hindi.
- Handy config: `~/Library/Application Support/com.pais.handy/settings_store.json`
  (`selected_model` key). Logs: `~/Library/Logs/com.pais.handy/handy.log`.
  Recorded audio kept under `.../recordings/`.
- Real-world accuracy on clear close-mic English: ~97–98% word accuracy.
  Known miss: niche brand names ("Qwen" heard as "Queen").

## 2. What NOT to use (Freefall / Skydive clone)

- Freefall (open-source Skydive clone) failed in practice: its **Live mode is
  cloud-only** (Gemini Live / OpenAI Realtime), locked off when a local voice
  model is set, and never persisted. Not worth the install for local-first use.
- Its safety-gate confirm pill expires after 3s by default → fix with
  `defaults write ai.freefall.app countdown -int 10`.
- Lesson: when an app's headline feature requires cloud backends, it conflicts
  with a local-first policy. Audit that before installing.

## 3. Video production (HyperFrames)

- HyperFrames (HeyGen, Apache-2.0) drives programmatic video composition from
  HTML. Six agent skills ship with it (see inventory).
- **Always watch the rendered video before delivering** — snapshot frames,
  check voice pronunciation, caption sync, spelling. Fix, then render again.
- YouTube Studio browser automation gotchas:
  - Thumbnails use a hidden file input — click it, don't try to set `value`.
  - Pasting into the description field eats newlines — use keyboard events.
  - A focus guard can steal focus mid-edit; re-focus the field before typing.
- Full pipeline is codified in the `yt-video-publish` skill.

## 4. macOS automation (no cloud, no paid APIs)

- Accessibility + Screen Recording permissions granted 2026-12-15; the local
  `cu` loop (screencapture + cliclick + AppleScript) works for see→act→verify.
- **launchd scripts cannot send keystrokes** — plan restart/UI tests around a
  logged-in GUI session instead.
- Tauri apps (e.g. Handy) expose buttons with **no AX value** — element-based
  AppleScript clicks fail; use coordinate clicks (`click at {x,y}`) after
  screenshots. On a 4K display shown at 2000px, transform display coords ×0.96
  to logical coords.
- Gatekeeper dialogs also need position clicks (button titles return
  "missing value").
- Hygiene rules: delete screenshots after computer-use sessions; bring the
  Claude app frontmost before asking for approvals and after cu tasks.

## 5. Workflow rules that stuck

- **Verify before mutating** — always check live state first; fix only the
  mismatch, never blind re-apply.
- **Skill autonomy** — match/search skills automatically for every task; the
  user never names skills.
- **Local-first / zero-paid-API** — prefer local oMLX models and open-source
  tools; never switch to paid inference without explicit approval.
- Deliver usable artifacts, not descriptions: inspect installed tools, test
  the result, hand over a copy-paste command or finished file.

## 6. Local infrastructure snapshot (2026-12-16)

- Mac Studio, Apple M5 Ultra, 96 GB RAM.
- oMLX serving local Qwen models (API-keyed, local only).
- Handy v0.10.3 for dictation (Qwen3-ASR 1.7B active).
- fwmem: local persistent memory (SQLite FTS5 + Markdown in ~/.claude/memory).
- 126 Claude skills installed (this repo).