# Free Faceless Reels Setup

Single-prompt, cross-platform AI Agent skill and Python toolchain to generate studio-grade vertical **1080×1920** faceless Reels and Shorts (`@30fps`) on **macOS, Linux, and Windows** — using **free open-source tools** (Remotion + neural `edge-tts` + local physical SFX + optional `image-generator` / `video-shotcraft` motion graphics).

---

## What's Inside

```text
.agents/skills/reel-studio/
├── SKILL.md                        # End-to-end single-prompt Reel workflow
├── references/
│   ├── motion_templates.md         # 1080x1920 safe zones, typography, scene choreography
│   └── presenter_modes.md          # Routing: photoreal stills + 2.5D motion, local clips, or funded I2V
└── scripts/
    ├── bootstrap_env.py            # Detects Node/npm/Chrome/FFmpeg/Python & scaffolds Remotion project
    ├── tts_and_align.py            # Generates neural voiceover (-14 LUFS) + sentence-clean word timings
    ├── gen_sfx.py                  # Synthesizes 4 physical WAV SFX (whoosh, shutter, lock, impact)
    └── publish_reel_resumable.py   # Faststarts MP4 + publishes via Meta Graph API resumable upload
```

---

## Prerequisites (100% Free)

- **Python 3.9+** (`edge-tts` is installed automatically into `~/.cache/reel-studio-venv` by `bootstrap_env.py`)
- **Node.js 20+** and **npm** (for Remotion rendering)
- **FFmpeg** (`brew install ffmpeg` on macOS, `apt install ffmpeg` on Ubuntu/Debian, `winget install Gyan.FFmpeg` on Windows)
- **Google Chrome or Chromium** (used by Remotion headless rendering)

---

## Quick Setup (Any Device)

### macOS / Linux
```bash
git clone https://github.com/bhatnagar-built/Free-Faceless-Reels-Setup.git
cd Free-Faceless-Reels-Setup
bash install.sh
```

### Windows (PowerShell)
```powershell
git clone https://github.com/bhatnagar-built/Free-Faceless-Reels-Setup.git
cd Free-Faceless-Reels-Setup
powershell -ExecutionPolicy Bypass -File .\install.ps1
```

### Optional Companion Motion Skills (Recommended)
To pair `reel-studio` with Remotion best practices and 124 product-promo shot recipes:
```bash
npx skills add remotion-dev/skills -g -y
git clone --depth 1 https://github.com/Vincentwei1021/video-shotcraft.git ~/.gemini/config/skills/video-shotcraft
```

---

## Pipeline Overview

1. **Check Environment & Scaffold Remotion:**
   ```bash
   python3 .agents/skills/reel-studio/scripts/bootstrap_env.py --check --ensure-tts
   python3 .agents/skills/reel-studio/scripts/bootstrap_env.py --init-project ./out/my-reel --install
   ```
2. **Generate Human Neural Voiceover + Word-Exact Sentence Captions:**
   ```bash
   python3 .agents/skills/reel-studio/scripts/tts_and_align.py \
     --script ./script.txt \
     --out-dir ./out/my-reel/public/audio \
     --captions-out ./out/my-reel/src/captions_phrases.json \
     --voice en-US-AvaMultilingualNeural \
     --rate "+10%"
   ```
3. **Generate Local Physical SFX:**
   ```bash
   python3 .agents/skills/reel-studio/scripts/gen_sfx.py --out-dir ./out/my-reel/public/audio/sfx
   ```
4. **Build Scenes & QA Stills in Remotion:**
   Sync scene transitions to `captions_phrases.json`, render QA preview frames with `npx remotion still`, verify Instagram safe zones (`y: 230..1440`, right rail `230px`), then render `1080x1920` H.264 MP4.
5. **Optional Direct Instagram Graph API Publish (Resumable Upload):**
   ```bash
   python3 .agents/skills/reel-studio/scripts/publish_reel_resumable.py \
     --video ./out/my-reel/out/reel.mp4 \
     --caption ./caption.txt \
     --env ./.env
   ```

---

## Single-Prompt Example

Once installed in your coding agent (`Antigravity`, `Claude Code`, `Codex`, or `Cursor`):

> *"Use `reel-studio` to create a 30-second vertical faceless Reel about `<my app/topic>` with a natural female voiceover, motion graphics, real app screenshots, and synced captions."*

---

## License

MIT — see [LICENSE](LICENSE).
