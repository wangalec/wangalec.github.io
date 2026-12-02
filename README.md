# wangalec.github.io

Personal site, built with [Astro](https://astro.build) and deployed to GitHub Pages on every push to `main`.

Needs Node 24 (`.nvmrc`).

```sh
npm install
npm run dev        # http://localhost:4321
```

## Daily music post

```sh
npm run day -- 2                        # new post for day 2
npm run day -- 2 ~/Music/bounce.wav     # + mp4 with a waveform
npm run day -- 2 bounce.wav cover.jpg   # + mp4 over a still image
```

Posts live in `src/content/posts/`, videos in `public/media/`.
GitHub rejects files over 100 MB, so keep mp4s small.
