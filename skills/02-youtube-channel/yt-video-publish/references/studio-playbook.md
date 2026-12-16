# YouTube Studio publishing playbook (computer-use / cu loop)

Workflow knowledge from publishing to Krishna Gupta's channel through the user's
Chrome. Use with the `mac-computer-use` skill (`~/Documents/Claude/computer-use/cu`).

## Coordinate & shell gotchas (cu)

- Screenshots are 3840×2160 displayed at 2000×1125: **display coords × 0.96 = click points**.
- `cmd+[` must be quoted in zsh: `$CU hotkey 'cmd+['` — unquoted gives "bad pattern".
- The Claude desktop app steals frontmost focus between commands (especially when
  the user sends a message). Before ANY typing: `$CU app "Google Chrome" && [ "$($CU frontmost)" = "Google Chrome" ]`.
  Clicks are focus-independent but land in whatever window is frontmost — if Claude
  is frontmost your "page" clicks hit the chat.
- Scrolling Studio/YouTube: click a NEUTRAL spot (page heading text) then
  `$CU key pagedown`. Never click empty space over the content grid — you will
  hit thumbnails/rows and launch videos (recover with `cmd+[`).
- An accidental mini-player can cover the bottom-right; hover it and click its X.
- AppleScript window/tab listing: use explicit loop counters, never
  `(index of w)` / `(index of t)` — they throw -1700 coercion errors.

## The channel-context trap (most important)

The Chrome Google account (krishna.glj@gmail.com) manages MANY channels
(WhatsVid, Orange Interior, COMPLETE CHUTIYAPA, PaisaSimple, MindfulHz, Tara
Arya, ...). The Studio channel context can silently switch to another channel:

- Symptoms: Krishna's channel URLs show "Oops, you don't have permission to
  view this page", or content belongs to another channel.
- Fix: click channel avatar (top-right) → **Switch account** → click
  "Krishna Gupta @krishnagupta7005" in the list.
- **Always verify which channel you're in before any mutation.** Only Krishna
  Gupta is in scope; never change anything on other managed channels.
- Grid/label data on youtube.com can be STALE (a playlist card showed "Public"
  while the playlist itself was already Private). Confirm state on the item's
  own page or dialog before mutating, and again after saving.

## Uploading a video

1. Studio (studio.youtube.com) in Krishna's context → Create → upload MP4.
2. Details: title, description, tags, audience, thumbnail, language
   **English (India)**.
3. Thumbnail upload: the edit page has NO visible upload button — a hidden
   `input[type=file][accept*="png"]` exists. Trigger via omnibox
   `javascript:` URL (`fi[i].click()`), then drive the macOS picker:
   `cmd+shift+G` → type full PNG path → Return → Return. Save sits at points
   (1267,189).
4. Description editor: NOT a `<textarea>`; JS value surgery doesn't work — GUI
   clicks only. Pasting at the top merges the last pasted line with the old
   first line; screenshot after pasting and insert a Return at the boundary if
   merged. Pasting into Studio's description can eat newlines generally.
5. Schedule: visibility → Scheduled → date/time. The schedule date shown in the
   content list and in the details panel can DISAGREE; if they do, flag it to
   the user rather than silently changing it.
6. Unverified accounts must verify by phone before scheduling gets a public
   date. The user supplies the OTP; only enter what they give you.

## Changing video visibility

Content list row → click the Visibility cell → Private/Unlisted/Public radio
panel → Save. Note: a video set to Private may disappear from the default list
view — that's expected, not lost.

## Playlist privacy workflow

House rule: keep all pre-existing playlists private; only new content public.

Auditing: Studio → Content → Playlists → View all (page through all rows), or
youtube.com/feed/playlists → **Owned** tab (grid cards show a Public/Private
subtitle, but see the staleness warning above).

Making one Private (proven path):
1. Studio playlists list row → 3-dot menu → **Edit on YouTube** (opens
   youtube.com/playlist?list=...).
2. Pencil (edit) button → Edit dialog → **Visibility** row → Set visibility
   menu → **Private** → Save → confirm "Edits saved" toast.
3. Or from youtube.com/feed/playlists card: 3-dot → **Edit** opens the same
   dialog inline; a greyed-out Save with the target option already checked means
   it's already in that state.
4. Verify on the playlist page header: "Playlist · Private · N videos".

## Publish checklist (end of every upload)

- [ ] Correct channel context (Krishna Gupta, not another managed channel)
- [ ] Title / description / 11-ish tags / language English (India)
- [ ] Custom thumbnail uploaded and saved
- [ ] Visibility + schedule exactly as the user asked — and NOTHING ELSE on the
      video touched if they said "keep this video as it is"
- [ ] Channel keywords saved (Channel dashboard saved earlier; About/description
      was left unset at the user's "keep it basic")
- [ ] All old videos + playlists private; only the new video public/scheduled
- [ ] Channel public/discoverable — verify without login:
      `curl -sL -A "Mozilla/5.0 ..." https://www.youtube.com/@krishnagupta7005`
      → HTTP 200, `<title>Krishna Gupta - YouTube</title>`, canonical
      `/@krishnagupta7005`. (Channels are public by default; this just confirms
      nothing regressed.)
- [ ] Screenshots deleted, Claude app re-activated, honest report of what was
      verified vs. left to the user