---
name: yt-video-publish
description: End-to-end YouTube video pipeline for the Krishna Gupta channel — HyperFrames production rules (voice/pronunciation, captions, chapter badges, self-review) plus browser-automated Studio publishing (upload, metadata, thumbnail, schedule, visibility, playlists). Use whenever the user asks to make, revise, upload, schedule, publish, or manage any YouTube video or channel content, mentions the Krishna Gupta channel or @krishnagupta7005, gives feedback on a rendered video (voice, captions, chapters, sync), or asks to do anything in YouTube Studio.
---

# YouTube Video Pipeline — Krishna Gupta Channel

Everything below was earned the hard way across the Dec 2026 tutorial-video project:
each rule is a revision the user personally asked for, or a failure mode that cost
real time. Follow them; they encode what "done" means for this user.

Two phases, two reference files:

1. **Producing/revising the video** → read `references/production-rules.md`
2. **Uploading/publishing via YouTube Studio** → read `references/studio-playbook.md`

## The user's bar for "done"

- The user judges videos by watching them. Never claim a video is good because
  `hyperframes check` passed — extract frames, watch it, fix what's wrong,
  then render. (This is a standing global rule for all video work.)
- Rendering is expensive (minutes per pass). Batch fixes, verify on snapshots,
  render once — not once per bug.
- Voice, caption sync, and chapter clarity are the three things this user
  rejects drafts for. Check all three explicitly before delivering.

## Standing constraints (never break these)

- **Local-first, zero paid APIs** for TTS/voice/music. Local models only
  (oMLX/Qwen, local Kokoro, bundled tools). Paid providers need explicit approval.
- **Never send anything to WhatsApp** without explicit per-send approval.
- **Computer-use hygiene** (mandatory, user rule): screenshots only in
  `~/Documents/Claude/computer-use/shots/`; delete every screenshot before
  ending the turn; activate the Claude app frontmost when handing control back;
  never touch the user's Claude input-box draft.
- **Never modify other channels.** The Chrome Google account manages many
  channels (WhatsVid, MindfulHz, PaisaSimple, ...). Only Krishna Gupta
  (@krishnagupta7005) is in scope for this pipeline. See the playbook for the
  channel-context-switch trap that makes this easy to violate.
- **Ask before destructive/hard-to-reverse actions** (delete videos, change
  schedules the user said to leave alone). If the user says "keep this video
  as it is", do not touch it — not even to "fix" an apparent bug.

## Quick channel facts

- Channel: Krishna Gupta — handle `@krishnagupta7005`, ID `UCgg6Lh5JFyzkIUsrBEYUz_w`
- Chrome is signed in as krishna.glj@gmail.com (owner)
- Audience: Indian — Indian-English pronunciation, English (India) metadata language
- First video published from this pipeline: https://youtu.be/J-rb4dumxWw (scheduled Dec 2026)
- Channel house rule the user set: **all old videos and playlists private; only
  new tutorial content public** so the channel reads clean to new viewers.