# /effects: 36 video effects for your clips, edited by Claude

A modified English version of [Dryxio/effects-skill](https://github.com/Dryxio/effects-skill) by Dryxio ([Agentic Academy](https://agentic-academy.fr)), MIT license.

Changes from the original: all on-screen texts, messages and docs are in English; in `spotlight`, `red-collage`, `cover-star` and `documentary` the text is placed so the head hides less of it; `headline-wall` no longer covers the face; `comment-box` and `profile-wall` no longer show made-up numbers. `orbit` shows 5 cards instead of 10, and `tier-list`, `quote-card`, `lineup`, `phone-fan`, `rabbit-hole`, `cinema` and `zoom-punch` no longer cover or crop the face.

You film a talking-head clip, type `/effects spotlight` in Claude Code, and get the video back in 4K with the effect.

## Install

You need [Claude Code](https://claude.com/claude-code), a Mac or Linux computer, [Node.js](https://nodejs.org) 18+, Python 3.11+ and ffmpeg (`brew install ffmpeg` on a Mac).

The easy way: paste this into Claude Code.

```
Install the skill https://github.com/madblokus/effects-skill into ~/.claude/skills/effects and run its setup.sh. If Node.js, Python or ffmpeg is missing, install it first. Tell me when it's ready.
```

Or by hand:

```bash
git clone https://github.com/madblokus/effects-skill ~/.claude/skills/effects
cd ~/.claude/skills/effects && ./setup.sh
```

It runs once, takes a few minutes and needs about 3 GB of free space.

## Use

Attach a vertical clip in Claude Code and type:

```
/effects spotlight
```

`/effects all` shows all 36 on your own clip first. You can also just talk: "/effects spotlight with the word FOCUS".

## The 36 effects

✂ = Claude cuts you out of the background, which takes longer (about 1 second per frame on a recent Mac).

| # | Effect | What it does |
|---|---|---|
| 1 | `glass-widgets` | Frosted glass widgets around you: counter, render bar, profile, top reels, player, followers. |
| 2 | `documentary` ✂ | Magazine cover: you in black and white on a neon ring, big headline, Follow button clicked. |
| 3 | `orbit` ✂ | Your reels orbit around you, behind your head and in front of your chest. |
| 4 | `kallaway-split` | A chart of your 7 best reels on cream paper, you below. |
| 5 | `spotlight` ✂ | Dark room and a neon word behind your head that flickers on. |
| 6 | `checklist` | A "Claude is editing" card whose 5 steps tick off one by one. |
| 7 | `timeline` | A purple editing panel (tracks, filmstrip, waveform, %) above your clip. |
| 8 | `lineup` | A row of round portraits of you from different moments of the clip. |
| 9 | `shortcut-rain` | Keyboard keys (⌘ C V Z) raining over the clip. |
| 10 | `red-collage` ✂ | Red collage: you cut out in black and white, big headline on a taped label. |
| 11 | `comment-box` | An Instagram-style comment sliding up at the bottom. |
| 12 | `cover-star` ✂ | Your name as a giant title behind your head. |
| 13 | `headline-wall` | Yellow sticky notes with your headlines at the top. |
| 14 | `phone-fan` | 3 phones in a fan: your clip in the middle, your reels on the sides. |
| 15 | `rabbit-hole` | Your clip nested inside itself, zooming forever. |
| 16 | `profile-wall` | Your Instagram profile and reel grid on top, your clip below. |
| 17 | `noise` | Retro camcorder: grain, faded colors, REC and date. |
| 18 | `the-bill` | A receipt slides in: 36 effects, $0.00. |
| 19 | `split-headline` | White top half with a headline and one highlighted word, your clip below. |
| 20 | `pastel-word` ✂ | Pastel background and a giant word behind you. |
| 21 | `tier-list` | An S/A/B/C/D tier list that fills up on the side. |
| 22 | `polaroid` | Your clip in a swinging polaroid with a handwritten caption. |
| 23 | `filmstrip` | Your clip on a scrolling 35 mm film strip. |
| 24 | `comic-book` | Comic style: punchy colors, dots, black frame and a BOOM! bubble. |
| 25 | `glitch` | Digital glitch: color split, jumping slices, a broken word. |
| 26 | `duotone` | Two-color look and a big word at the bottom. |
| 27 | `scanline` | Old green monitor: scan lines, light bar, terminal text. |
| 28 | `cinema` | Cinema black bars, teal and orange, subtitle and chapter title. |
| 29 | `breaking-news` | News banner: LIVE, headline, ticker, clock. |
| 30 | `quote-card` | A big quote on a card with your name and photo. |
| 31 | `countdown` | A 3, 2, 1 countdown before your clip starts. |
| 32 | `progress-ring` | Story-style progress bar on top and a percentage ring. |
| 33 | `emoji-burst` | Emojis bursting around your face. |
| 34 | `neon-frame` | A flickering neon tube frame and a glowing word. |
| 35 | `typewriter` | Your text typed letter by letter in a terminal window. |
| 36 | `zoom-punch` | Hard zooms on your face, on the beat, one word per punch. |

## Good to know

- No graphics card (PC without NVIDIA, Intel Mac): ✂ effects work but are slow, about 15 s per frame. Add `--seconds 5` to test, or `--fast` for a quicker, rougher cutout.
- Follower, view and chart numbers in the defaults are placeholders. Give your real ones.
- [Remotion](https://www.remotion.dev/license) is free for individuals and companies of up to 3 people. Bigger companies need a license.
- The cutout uses [BiRefNet](https://github.com/ZhengPeng7/BiRefNet) (MIT license).
- Fonts (Anton, Lora, Inter, JetBrains Mono, Caveat) load from Google Fonts at render time and are not included here.

## License

MIT. Original work copyright (c) 2026 Dryxio, see [LICENSE](LICENSE).
