---
title: "30 days of music: day 1"
date: 2026-12-01
day: 1
description: "Day 1 of a 30-day music challenge: the rules, and a study on APT."
---

*Inspired by [December writing challenge](https://arb8020.github.io/posts/december-writing-day-1/).*

## Why

Fuck you, Chiraag.

IMO, people don't like things because of anything innate. You like stuff you're familiar with and a little bit good at, and somehow you've ended up where this is true. But trying something completely new means that you'll suck for a while, and most people (including me) hate that. But this is a good way to force yourself into something new and give yourself an excuse to suck.

Why music? Everyone thinks they have good music taste, right? Let's find out...

## The rules

### The challenge

- **Unit of work:** one audio clip a day, plus a few notes on what I did and what I learned
- **Social:** posted here
- **Guardrail:** don't miss two days in a row

### Ground rules

- The final track has to come out of a real DAW (Ableton, Logic, etc.). Suno is OK for samples.
- Otherwise, anything AI is fair game. For example: to generate ideas, to control a DAW through an MCP or something I build, to learn about music, etc.

## Day 1: a study on APT.

### The structure

Most pop songs use roughly the same template:

> Intro → Verse → Pre-chorus → Chorus → Verse → Pre-chorus → Chorus → Bridge → Chorus (bigger) → Outro

APT. moves the chorus to the front, before the first verse. Basically the same thing as putting the hook at the front of a reel.

### The beat

<iframe class="yt" width="356" height="200" src="https://www.youtube-nocookie.com/embed/ekr2nIex040?start=6&end=20" title="ROSÉ & Bruno Mars - APT. (0:06 to 0:20)" loading="lazy" allow="encrypted-media; picture-in-picture" allowfullscreen></iframe>

The beat traces back to "Mickey" by Toni Basil, which was a cover of "Kitty" by a British band called Racey.

<iframe class="yt" width="356" height="200" src="https://www.youtube-nocookie.com/embed/0aqLwHP4y6Q?start=0&end=15" title="Toni Basil - Mickey (0:00 to 0:15)" loading="lazy" allow="encrypted-media; picture-in-picture" allowfullscreen></iframe>

Here's the pattern:

```
hat    x  x  x  x  x  x  x  x
snare  .  .  x  .  .  .  x  .
kick   x  .  .  x  .  x  .  .
       1  &  2  &  3  &  4  &
```

Recreation in Ableton:

<audio class="clip" controls preload="metadata" src="/media/day-01-beat.m4a"></audio>

### The chords

The "don't you want me like I want you, baby" part is **IV–V–vi–I** in E♭: A♭, B♭, Cm, E♭. The IV and V build up, the vi is a minor chord, and then it resolves to I.

<iframe class="yt" width="356" height="200" src="https://www.youtube-nocookie.com/embed/ekr2nIex040?start=31&end=45" title="ROSÉ & Bruno Mars - APT. (0:31 to 0:45)" loading="lazy" allow="encrypted-media; picture-in-picture" allowfullscreen></iframe>

Same progression in "Night Changes" ("we're only getting older, baby"):

<iframe class="yt" width="356" height="200" src="https://www.youtube-nocookie.com/embed/syFZfO_wfMQ?start=38&end=52" title="One Direction - Night Changes (0:38 to 0:52)" loading="lazy" allow="encrypted-media; picture-in-picture" allowfullscreen></iframe>

Recreation in Ableton:

<audio class="clip" controls preload="metadata" src="/media/day-01-chords.m4a"></audio>

## What I learned about AI + music

- With no context, Claude couldn't get the beat at all.
- I gave Claude a recording and it wrote scripts to find the drums by frequency, but it still didn't work.
- Then I gave it the actual sheet, and it finally got it.
- Suno takes a different approach. It does text → actual sound waves. It's really good now (some popular songs on Spotify are generated with AI), but it's kind of like being able to vibecode something without ever being able to read the code. Which is why Suno's approach to getting the MIDI is another sound → MIDI model, since it doesn't have the actual raw DAW files.

## Next

Explore more genres of music, and think about what would be a good apparatus for Claude. I'm not giving up on this idea yet 😂
