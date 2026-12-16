---
name: mac-computer-use
description: Control this Mac's screen and apps — open apps, click, type, take screenshots — via the local cu loop (screencapture + cliclick + AppleScript). Free, no API. Use whenever a task requires interacting with macOS desktop apps rather than files or the web, or when the user asks to automate, click, type, or "see" their screen.
---

# Local Computer Use (cu loop)

Control the user's Mac with a see → act → verify loop. Everything is local
and free — never suggest the paid Anthropic computer-use API for this; the
user explicitly chose the free route ("I mean free one", 2026-12-15).

## Tooling

Executor: `~/Documents/Claude/computer-use/cu` (bash; details in its README.md)

```bash
CU=~/Documents/Claude/computer-use/cu
$CU shot [file]        # capture screen, prints PNG path
$CU click X Y          # left click (points); also move/dblclick/right
$CU type TEXT          # type into focused window
$CU key NAME[:N]       # return, tab, space, delete, esc, arrows, f1-f12
$CU hotkey MOD+KEY     # cmd+a, cmd+shift+4, cmd+q
$CU app NAME           # activate app AND wait until frontmost (fails otherwise)
$CU frontmost          # frontmost app name
$CU size               # screen size in points (1920x1080, Retina 2x)
```

Permissions already granted: Accessibility + Screen Recording for the Claude
app. If they stop working, re-check System Settings → Privacy & Security.

## Coordinates

Screenshots are 2x: screenshot pixels ÷ 2 = click points.
Screenshot at display scale → multiply displayed coords by the scale note
given with the image → divide by 2 for points.

## Workflow (always)

1. `$CU shot` and **look at it** (Read the PNG) before acting.
2. Act: activate the target app with `$CU app NAME` (it waits for focus),
   then click/type.
3. `$CU shot` again and **look** to verify the result.
4. Report what actually happened, including anything that went wrong.

## Focus-steal gotcha (important)

The Claude desktop app reclaims frontmost focus between commands, so typed
text can land in Claude's own input box. Mitigations, best first:

1. **Focus-free text**: `osascript -e 'tell application "TextEdit" to set text
   of document 1 to "..."'` (or the app's AppleScript equivalent) — no focus
   needed, most reliable.
2. **Same-command guard**: `$CU app X && [ "$($CU frontmost)" = "X" ] && $CU type "..."`
   — activate and type inside one shell command.
3. If text lands in Claude's input box: clear it immediately
   (`$CU hotkey cmd+a && $CU key delete`) and tell the user.

Clicks are focus-independent (a click activates the window under it).

## Other recurring situations

- **First-run dialogs** (e.g., "Welcome to Notes"): screenshot, find the
  button, click it by coordinate, then continue.
- **Modal blocks**: if a keystroke had no effect, screenshot first — a dialog
  is probably intercepting input.
- **Cleanup**: close unsaved test documents (`... close every document saving
  no`).
- **Finish rule (user rule, 2026-12-15)**: when the computer-use task is done,
  bring Claude back to the front: `osascript -e 'tell application "Claude" to
  activate'` — do this after screenshots are deleted and before ending the turn.

## Screenshot privacy (mandatory)

Screenshots capture the whole screen — private content, passwords, messages.
- Keep capture files in `~/Documents/Claude/computer-use/shots/` only.
- **Delete every screenshot taken during the session before ending the turn
  or when the session ends** (user rule, 2026-12-15):
  `rm -f ~/Documents/Claude/computer-use/shots/*.png`
  Keep a shot only if the user explicitly asked to keep it (e.g., a
  deliverable they want sent/saved elsewhere — then move it out of `shots/`
  first and say so).

## Safety rules

- Ask before anything destructive or hard to undo (deleting files, sending
  messages/emails, purchases, settings changes).
- Never click through password fields, permission prompts, or payment flows
  on the user's behalf — let the user do those.
- Keep commands auditable: one clear action per command, report each result.
- Don't leave the user's apps in a modified state without saying so.

## Proactive offer

When a task needs desktop interaction (an app with no CLI/API, a GUI-only
workflow, "check what's on my screen"), offer to do it with this skill
instead of just explaining how — the user has asked for that offer by default.