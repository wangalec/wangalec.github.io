#!/usr/bin/env bash
# Start a new day of the music challenge.
#
#   npm run day -- 2                      # just the post
#   npm run day -- 2 ~/Music/bounce.wav   # post + mp4 with a waveform
#   npm run day -- 2 bounce.wav cover.jpg # post + mp4 over a still image
set -euo pipefail

day="${1:?usage: npm run day -- <day> [audio] [image]}"
audio="${2:-}"
image="${3:-}"
nn=$(printf '%02d' "$day")
post="src/content/posts/day-$nn.md"
video=""

if [[ -n "$audio" ]]; then
  mkdir -p public/media
  video="/media/day-$nn.mp4"
  out="public$video"
  if [[ -n "$image" ]]; then
    ffmpeg -y -loop 1 -i "$image" -i "$audio" \
      -vf "scale=1280:-2" -c:v libx264 -tune stillimage -crf 28 -pix_fmt yuv420p \
      -c:a aac -b:a 192k -shortest -movflags +faststart "$out"
  else
    ffmpeg -y -i "$audio" -filter_complex \
      "[0:a]showwaves=s=1280x720:mode=cline:rate=24:colors=0xfb923c,format=yuv420p[v]" \
      -map "[v]" -map 0:a -c:v libx264 -crf 30 -c:a aac -b:a 192k -movflags +faststart "$out"
  fi
  echo "wrote $out ($(du -h "$out" | cut -f1))"
fi

if [[ -e "$post" ]]; then
  echo "$post already exists, leaving it alone"
  exit 0
fi

cat > "$post" <<MD
---
title: "30 days of music: day $day"
date: $(date +%F)
day: $day
${video:+video: "$video"}
---

## What I worked on

## What I learned
MD
echo "wrote $post"
