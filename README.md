# Airbit

**See how WiFi speaks in waves.**

An interactive visualization of Phase Shift Keying (PSK) — the modulation scheme that encodes your data into radio waves. Type a message, watch it become a packet, and see every bit ride through the air as a phase-shifted waveform.

**[Try it live →](https://airbit.andenwick.dev)**

![Airbit screenshot](screenshot.png)

## What it does

You type a message. Airbit builds a real WiFi frame (preamble, SFD, MAC addresses, type field, payload), converts it to a binary bitstream, and animates the Phase Shift Keying waveform in real time. A synchronized circuit diagram shows the signal path from data register through phase shifter to antenna.

## How it works

- **Single HTML file** — no build tools, no dependencies. Vanilla JS, Canvas 2D, Web Audio API.
- **Pre-computed wave data** — all sine values calculated into `Float32Array` at build time. The animation loop reads arrays, never calls `Math.sin`.
- **Viewport-clipped rendering** — at 4x zoom the canvas is ~9600px wide, but only the visible ~800px window gets drawn each frame.
- **Offscreen background cache** — the grid, timing ruler, and field markers render once to an offscreen canvas. Only redrawn when the wave structure changes.
- **Web Audio synthesis** — no audio files. Oscillator bursts and noise buffers generate click sounds with zero latency.

## Controls

| Control | Action |
|---------|--------|
| **Play/Pause** | Start or pause the transmission animation |
| **Step** | Advance one bit at a time |
| **Reset** | Restart from the beginning |
| **Repeat** | Loop the animation continuously |
| **Speed** | 0.1x to 3x playback speed |
| **Zoom** | 1x to 4x horizontal zoom |
| **Drag** | Scrub through the waveform |
| **Click packet bar** | Edit individual packet fields |

## Built with

Vanilla JavaScript, HTML5 Canvas, Web Audio API. No frameworks. No build step.

---

*Built by [Anden Wick](https://andenwick.dev)*
