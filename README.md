# whiteboardFilter

A bash script that uses ImageMagick to clean up photos of whiteboards — turning washed-out, uneven shots into crisp, high-contrast images.

## Requirements

- [ImageMagick](https://imagemagick.org/) (`brew install imagemagick`)

## Usage

```bash
./whiteboardFilter.sh <input_file>
```

The output is saved alongside the input with `_wc` appended to the filename:

```
photo.jpg  →  photo_wc.jpg
board.png  →  board_wc.png
```

Example:

```bash
./whiteboardFilter.sh whiteboard.jpg
# produces whiteboard_wc.jpg
```

## macOS Automator App

`WhiteboardFilter.app` is an Automator application that wraps the script with a GUI file picker. To use it:

1. Open `WhiteboardFilter.app` in Automator
2. Confirm the shell script path points to `whiteboardFilter.sh` in this folder
3. Save and run — it will prompt you to choose an image file

## How It Works

The script applies a sequence of ImageMagick operations:

1. **DoG morphology** — Difference of Gaussians to extract edges/ink strokes
2. **Negate + normalize** — Inverts and stretches contrast
3. **Blur** — Slight smoothing to reduce noise
4. **Level adjustment** — Sets black/white points and gamma to produce a clean white background with dark text

```bash
convert "$1" -morphology Convolve DoG:15,100,0 -negate -normalize -blur 1x1.2 -channel RBG -level 40%,90%,0.1 -quality 60 "$outFile"
```

## Background

Originally based on [this GIMP guide](http://matthew.mceachen.us/blog/how-to-clean-up-photos-of-whiteboards-with-gimp-403.html), adapted to run from the command line using ImageMagick by [Leland Batey](https://gist.github.com/lelandbatey/8677901). Further developed with an Automator app wrapper and test images.

## License

MIT — see [LICENSE](LICENSE).
