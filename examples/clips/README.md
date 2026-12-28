# Example clips

Media for `examples/showcase.typ`:

- `llamigos-ice.gif`: animated GIF, 400 x 226, 6 s.
- `llamigos-berry.gif`: animated GIF, 400 x 226, 3 s, loaded from GitHub as the web GIF, and `llamigos-berry.jpg`, its poster.
- `llamigos-train.mp4`: 19 s video with sound (H.264 and AAC, 640 x 360), and `llamigos-train.jpg`, its poster.
- `buck-bunny.jpg`: the poster of the web video.
- `spl.mp4`: H.264 High, 1920 x 1080, 60 fps, 27 s (its AAC sound is not played), and `spl.svg`, its poster.

## Credits

| Files | Source | License |
| --- | --- | --- |
| `llamigos-*` | [Caminandes 3: Llamigos](https://studio.blender.org/films/caminandes-3/), © Blender Foundation. Cut, scaled and converted to GIF | [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) |
| `buck-bunny.jpg`, web video | [Big Buck Bunny](https://peach.blender.org), © Blender Foundation. A still from the film; the video is loaded from test-videos.co.uk | [CC BY 3.0](https://creativecommons.org/licenses/by/3.0/) |

The clips were cut from the [480p file](https://video.blender.org/videos/watch/23f3ef79-15dc-44c5-aa45-cf92e78a4509) of the film:

```bash
gif="split[a][b];[a]palettegen=max_colors=96:stats_mode=diff[p];[b][p]paletteuse=dither=bayer:bayer_scale=4:diff_mode=rectangle"
ffmpeg -ss 11 -t 6 -i llamigos.mp4 -vf "fps=10,scale=400:-2:flags=lanczos,$gif" -loop 0 llamigos-ice.gif
ffmpeg -ss 49.92 -t 2.9 -i llamigos.mp4 -vf "fps=12,scale=400:-2:flags=lanczos,$gif" -loop 0 llamigos-berry.gif
ffmpeg -ss 33.875 -t 19 -i llamigos.mp4 -vf scale=640:360:flags=lanczos -c:v libx264 -preset slow -crf 25 -pix_fmt yuv420p -c:a aac -b:a 96k -movflags +faststart llamigos-train.mp4
ffmpeg -i llamigos-berry.gif -frames:v 1 -q:v 3 llamigos-berry.jpg
ffmpeg -ss 43 -i llamigos.mp4 -frames:v 1 -vf scale=640:360:flags=lanczos -q:v 3 llamigos-train.jpg
```

## Showcase deck

Rebuild the deck from the repository root:

```bash
typst compile --root . examples/showcase.typ examples/showcase.pdf
```

To embed a screen recording (for example a macOS `.mov`), convert it to H.264 MP4 without sound first:

```bash
ffmpeg -i recording.mov -c:v libx264 -preset slow -crf 26 -pix_fmt yuv420p -vf "scale=1920:-2" -an -movflags +faststart examples/clips/recording.mp4
```

In `showcase.typ`, pass it to a screenshot slot: `shot(path("/img/screenshot-drawing.png"), width: 10.6cm, ratio: 3549 / 2024, video: path("clips/recording.mp4"))`. The recording then plays over the screenshot.
