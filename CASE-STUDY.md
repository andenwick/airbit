# Airbit — Case Study

## Why I built this

I was studying how WiFi works at the physical layer and hit a wall. Every explanation of Phase Shift Keying was either a textbook diagram with no movement, or a lecture that assumed you already knew signal processing. I wanted to actually *see* what happens when a router turns my text message into radio waves — bit by bit, in real time.

## The single-file decision

Airbit is one HTML file. No React, no bundler, no node_modules. This was deliberate.

The entire point is accessibility — someone should be able to right-click, View Source, and read the code that draws the wave they're looking at. A build step would break that. A framework would add thousands of lines between the reader and the actual rendering logic. For an educational tool, the architecture *is* part of the lesson.

## Why Canvas, not SVG or DOM

The waveform is hundreds of data points rendered every frame, and at 4x zoom the canvas is ~9600px wide. SVG would mean thousands of DOM nodes reacting to every frame. Canvas gives me a pixel buffer I fully control.

The tradeoff is I lose declarative layout and accessibility. Worth it here — this is a visual animation, not a document.

## Performance: viewport clipping

At 4x zoom I was getting frame drops. The fix was obvious once I profiled it: I was clearing and redrawing 9600px of canvas every frame when only 800px was visible. Now `draw()` only touches pixels inside `scrollLeft ± 50px`. The background grid renders once to an offscreen canvas and gets `drawImage`'d as a stripe.

## Pre-computed wave data

The wave values live in `Float32Array`s built once when the packet changes. The animation loop indexes into these arrays — no trig calls in the hot path. Same approach for peak detection: I find all wave peaks at build time and store their x-positions in an array. The sound system walks this array with a pointer instead of scanning the waveform.

## Audio without samples

Web Audio API lets you synthesize sounds from scratch with oscillators and noise buffers. The wave-peak clicks are a short sine sweep (different frequencies for shifted vs. unshifted bits). The bit-boundary clock tick is a 4ms noise burst through a highpass filter. No audio files to load, no latency.

## What I'd do next

- Touch/mobile support (it's desktop-only right now)
- BPSK vs QPSK vs 16-QAM comparison mode
- Decode mode — paste a waveform, watch it get demodulated back to bytes

---

*March 2026*
