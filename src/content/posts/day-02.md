---
title: "30 days of music: day 2"
date: 2026-12-02
day: 2
description: "Day 2: Clocks, and giving Claude a way to measure how close a sound is."
---

## Day 2: Clocks

Breaking up the original Clocks song into stems (which is basically groups of sounds, in this case it would be piano, drums, and bass).

[lalal.ai](https://www.lalal.ai/) is one, the other open source one is [Demucs](https://github.com/facebookresearch/demucs), which was a Meta AI project a while ago.

With this, we can compare each stem with the track in Ableton. At a high level, you decide some way of measuring similarity, and Claude can try different sounds and adjust the sounds to try to get something similar.

- **Waveform** = a list of numbers, 44,100 per second. This is like the sine wave you learn in physics: any sound is just a bunch of sine waves added together.
- A piano's note is a mix of frequencies (for example, middle C at 262 Hz, with overtones at 2×, 3×, 4× that). This is what gives each instrument its unique sound.

![A pure sine wave at middle C next to a piano playing middle C. The sine is a smooth wave with one frequency; the piano's wave is lumpier and has peaks at 2, 3 and 4 times the base frequency.](/media/day-02-waveform.png)

- **Tonal balance**
  - Distribution of audio energy (basically just loudness) across the frequency spectrum, 20 Hz to 20 kHz.

![Tonal balance of the bass, piano and drums in the original. Bass peaks around 100 Hz, piano around 300 to 600 Hz, and drums stay spread out all the way up to 16 kHz.](/media/day-02-tonal-balance.png)

- To compare, we can chop up the audio into slices, get a tonal balance per slice, and compare to get similarity.
- Then we look at the **envelope** (how loud it is overall over time). That way, let's say a drum doesn't fade fast enough, we can catch that here.
  - Compute loudness every few milliseconds.
  - Then we figure out the notes (detect a jump in energy), and we can measure attack / decay / sustain floor.

![Loudness over time for a piano note and a kick drum, each played twice. The piano rings and only drops about 14 dB before the next note. The kick drops away to silence in about half a second.](/media/day-02-envelope.png)

## Piano, drums, bass: recorded stem vs Ableton track

![Tonal balance of the original stem vs the Ableton track for each part. Piano is 3.6 dB apart, bass 3.8 dB, drums 2.2 dB. The lines mostly overlap.](/media/day-02-stem-vs-ableton.png)

Piano:

<audio class="clip" controls preload="metadata" src="/media/day-02-ableton-piano.m4a"></audio>

Bass:

<audio class="clip" controls preload="metadata" src="/media/day-02-ableton-bass.m4a"></audio>

Drums:

<audio class="clip" controls preload="metadata" src="/media/day-02-ableton-drums.m4a"></audio>

## Clocks

<iframe class="yt" width="356" height="200" src="https://www.youtube-nocookie.com/embed/PFW2uSCZ0uE?start=79&end=94" title="Coldplay - Clocks (1:19 to 1:34)" loading="lazy" allow="encrypted-media; picture-in-picture" allowfullscreen></iframe>

## Final Ableton track

<audio class="clip" controls preload="metadata" src="/media/day-02-ableton-mix.m4a"></audio>
