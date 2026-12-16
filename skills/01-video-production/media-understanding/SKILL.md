---
name: media-understanding
description: Watch, listen to and read media end to end — images, PDFs, video (frames), audio/video transcription (local Whisper), plus editing primitives (ffmpeg, ImageMagick, yt-dlp, pandoc). Use whenever the user shares or asks about an image, PDF, video, audio file, YouTube link, or asks to "watch", "listen to", "transcribe", "summarize a video", "read this PDF", or edit/produce media.
---

# Media Understanding & Editing Pipeline

All local, free, offline. No paid APIs. Verified working 2026-12-15 on macOS (Apple Silicon).

## 1. Images and PDFs — read directly
- **Images** (png/jpg/gif/webp): use the Read tool on the file path. You see them natively.
- **PDFs**: Read tool with `pages` param (e.g. "1-10", max 20/request). For text-only extraction at scale, `pandoc file.pdf -t plain` or `pdftotext` if present.
- Multiple images: Read each; they render visually.

## 2. Video — watch via frames
You cannot ingest video streams directly. Extract keyframes and Read them:
```bash
# Scene-change keyframes (best for "what happens in this video"):
ffmpeg -i IN.mp4 -vf "select='gt(scene,0.3)',showinfo" -vsync vfr -frames:v 12 frames/f%03d.png
# Or evenly spaced: one frame per N seconds
ffmpeg -i IN.mp4 -vf "fps=1/5" -frames:v 24 frames/f%03d.png
```
Then Read the frames (a handful at a time). Combine with the audio track (below) for full understanding.
- Online video: `yt-dlp -o "%(id)s.%(ext)s" URL` first (audio-only with `-x --audio-format m4a` when only speech matters).
- **This brew ffmpeg build has NO `drawtext` filter** (no freetype). For text overlays/burn-ins use ImageMagick-composited PNGs overlaid via ffmpeg, or the `subtitles=`/`ass=` filters (present).

## 3. Audio — transcribe with local Whisper
Model: `~/.claude/models/ggml-base.en.bin` (base.en, 141MB). For noisy/accented audio upgrade to `ggml-small.en.bin` or `ggml-medium.en.bin` from huggingface.co/ggerganov/whisper.cpp.
```bash
# Normalize any audio/video to 16kHz mono wav:
ffmpeg -y -i IN -ac 1 -ar 16000 -c:a pcm_s16le out.wav
# Transcribe:
whisper-cli -m ~/.claude/models/ggml-base.en.bin -f out.wav -nt   # -nt = no timestamps
# With timestamps / SRT:  -l auto -osrt out
```
- Extract a video's speech first: `ffmpeg -i IN.mp4 -vn -ac 1 -ar 16000 out.wav`.
- TTS for testing/voiceovers: macOS `say -o x.aiff "..."` then afconvert.

## 4. Editing primitives (installed & verified)
- **ffmpeg** (9.x): cut/concat/resize/mux — `ffmpeg -i in -ss 00:01:00 -t 30 out.mp4`.
- **ImageMagick 7** (`magick`): resize, crop, composite, convert, annotate (always pass `-font /System/Library/Fonts/Helvetica.ttc`).
- **yt-dlp**: download YouTube/etc. **pandoc + typst**: markdown↔PDF/docs. **gh**: GitHub CLI.
- Batch/automation scripts: write them in this skill's dir or the project, pass paths as args.

## Workflow for "watch this video and tell me X"
1. Get file (local path or yt-dlp). 2. `ffmpeg` → wav → whisper-cli transcript. 3. `ffmpeg` scene frames → Read. 4. Answer from transcript + frames together. For long videos (>20 min), chunk the transcript and skim frames at 1/10s intervals first, then zoom.