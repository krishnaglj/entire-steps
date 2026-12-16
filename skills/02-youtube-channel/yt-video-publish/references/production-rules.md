# Production rules — every revision the user taught

These come from the user's own feedback on the Krishna Gupta tutorial videos
(Dec 2026). Each one is a real rejection or correction, not a hypothetical.

## 1. Watch the video yourself before rendering

Always watch the video yourself (snapshot frames and extracted MP4 frames) and
fix issues BEFORE rendering and before sending to the user. Example that caused
this rule: a chapter-2 highlight fired ~2s late versus the narration; the user
caught it by watching ("Chapter 2, highlight didn't came on time. Check this
kind of mistakes and fix it.").

Practical loop:
- `npx hyperframes snapshot --at <seconds>` around every timing-critical moment
  (chapter starts, chip highlights, caption transitions) and LOOK at the frames.
- Compare overlay timing against the audio transcript timestamps, not against
  where you *think* the narration is.
- After any timing edit, re-snapshot at the same timestamps before rendering.

## 2. Voice & pronunciation — Indian audience

- Target audience is Indian: choose Indian-friendly pronunciation. The user
  rejected an American-English voice outright ("the earlier version was better
  than this, that American English version... a lot of pronunciation issues").
- The user auditioned candidates and picked **Siddhant** (male, Indian English)
  from two samples sent for comparison. When in doubt, offer 2-3 voice samples
  (WAV files) for the user to pick before cutting the full voiceover.
- If a voice sounds wrong, dig deeper: research the best local voices, and
  install open-source/local options if needed (Maya voices were installed and
  driven via `gen_maya_takes.py`; Kokoro via `npx hyperframes tts`). Never reach
  for a paid TTS API without explicit approval.
- Regenerating a voice means regenerating the WHOLE voiceover cut and re-syncing
  captions to the new audio (see rule 3).

## 3. Captions — sync AND spelling

Two separate failures were reported:
- **Sync**: "Audio isn't properly synced with captions." After ANY voiceover
  regeneration, re-derive caption timings from the new audio — don't reuse
  timings from the old take (`remap_timeline.py` exists for exactly this).
- **Spelling**: "a lot of spelling mistakes in the captions, a lot of typos."
  Proofread every caption line against the intended script word by word.
  Auto-transcription and TTS both introduce silent errors ("CloudCode" for
  "Claude Code" style mistakes). Read the transcript file, not just the render.

## 4. Chapters — timing, context, and persistence

Three lessons, all from the user:
- **Timing**: chapter badge/highlight must fire exactly when the chapter's
  narration starts (see rule 1 for how this was caught).
- **Context**: every chapter card must tell the viewer WHEN it starts and WHAT
  it is about. Rejection: "I didn't understand what the chapter three is about
  ... it's never aligned with any kind of context. It loads and disappears
  after a few seconds." A chapter overlay that pops up without setting up
  context is worse than none.
- **Consistency**: chapters 1 and 2 passing set the bar for 3+ — same style,
  same duration on screen, same alignment with narration.

## 5. What makes a good tutorial for this channel (the user's brief)

- 3–5 minutes, detailed, explain EVERY step.
- Cover all prerequisites: what Claude plans/tools are needed, what to install.
- Make it work for Mac / Windows / Linux — everyone.
- Research retention tactics first: hook, curiosity gaps till the end, ask for
  likes/comments, and ask viewers to subscribe for more content like this.
- Channel branding: Krishna Gupta. Graphics + audio included by default.
- A catchy custom thumbnail is expected (generate one; see studio playbook for
  uploading it).

## 6. Working with the user mid-task

- The user sends sample audio for review over WhatsApp ("Ideas" group) — but
  only send on explicit approval, every time.
- Expect terse, direct feedback ("Siddhant is better", "not impressed"). Treat
  each complaint as a rule to add here, then re-verify the whole video against
  ALL rules before the next render — a fix for one issue must not regress
  another.
- After fixes, deliver with an honest note of what was verified and what the
  user should double-check (e.g., final pronunciation pass by ear).