#!/usr/bin/env bash
# Installs everything /effects needs: Remotion (Node) + the AI cutout (Python, rembg + BiRefNet).
set -euo pipefail
cd "$(dirname "$0")"

say() { printf '%s\n' "$*"; }
need() { command -v "$1" >/dev/null 2>&1; }

need node || { say "✗ Node.js 18+ is required: https://nodejs.org"; exit 1; }
need ffmpeg || { say "✗ ffmpeg is required (macOS: brew install ffmpeg · Linux: sudo apt install ffmpeg)"; exit 1; }
need ffprobe || { say "✗ ffprobe is required (it ships with ffmpeg)"; exit 1; }

say "→ Installing Remotion…"
npm install --no-audit --no-fund --loglevel=error
npx remotion browser ensure >/dev/null

PY=""
for c in python3.12 python3.13 python3.11 python3.14 python3; do
  if need "$c" && "$c" -c 'import sys; sys.exit(0 if sys.version_info[:2] >= (3, 11) else 1)' 2>/dev/null; then PY="$c"; break; fi
done
[ -n "$PY" ] || { say "✗ Python 3.11+ is required for the cutout: https://www.python.org/downloads/"; exit 1; }

say "→ Installing the AI cutout ($PY)…"
[ -d .venv ] || "$PY" -m venv .venv
.venv/bin/python -m pip install --quiet --upgrade pip
.venv/bin/python -m pip install --quiet "rembg[cpu]" pillow numpy
# With a graphics card (Apple Silicon Mac or NVIDIA) the cutout goes from ~15 s to ~1 s per frame.
if { [ "$(uname -s)" = "Darwin" ] && [ "$(uname -m)" = "arm64" ]; } || need nvidia-smi; then
  say "→ Graphics card found: installing acceleration (PyTorch)…"
  .venv/bin/python -m pip install --quiet torch torchvision timm kornia einops "transformers<5"
fi

say "→ Downloading the cutout model (one time, ~1 GB)…"
.venv/bin/python scripts/cutout.py warmup

say "✓ /effects is ready. In Claude Code: /effects glass-widgets (with your video attached)"
