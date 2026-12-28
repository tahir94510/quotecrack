#!/usr/bin/env python3
"""Cuts the promo film together from frames of the real game.

  STORE_LANG=en STORE_DEVICE=video STORE_OUT=/tmp/film \
    flutter test test/preview/store_shots_test.dart --tags preview
  python3 tool/make_promo_video.py /tmp/film en out.mp4

The test films the scenes and notes when the game played a sound; this script
lays the frames on their plates, fades between scenes and puts the game's own
sounds and music where they were heard. 1920x1080, 30 fps. Needs ffmpeg, Pillow.
"""
import subprocess
import sys
from pathlib import Path

from PIL import Image, ImageDraw

ROOT = Path(__file__).resolve().parent.parent
AUDIO = ROOT / "assets/audio"
FPS, FADE = 30, 0.45
END_SECONDS = 3.4
RADIUS = 46

film, lang, target = Path(sys.argv[1]) / sys.argv[2], sys.argv[2], sys.argv[3]


def ff(*args):
    subprocess.run(["ffmpeg", "-y", "-v", "error", *map(str, args)], check=True)


def compose(name):
    """Lays one scene on its plate(s); returns (clip, seconds, sounds)."""
    lines = (film / f"{name}.txt").read_text().splitlines()
    _, frames, size = lines[0].split()
    _, x, y = lines[1].split()
    sounds = [(int(a) / FPS, b) for a, b in (l.split() for l in lines[2:] if l)]
    w, h = map(int, size.split("x"))
    big = Image.new("L", (w * 4, h * 4), 0)
    ImageDraw.Draw(big).rounded_rectangle([0, 0, w * 4 - 1, h * 4 - 1],
                                          RADIUS * 4, fill=255)
    mask = film / f"{name}-mask.png"
    big.resize((w, h), Image.LANCZOS).save(mask)
    seconds = int(frames) / FPS
    plates = sorted(film.glob(f"{name}-[0-9].png"))
    inputs = []
    for p in plates:
        inputs += ["-loop", 1, "-framerate", FPS, "-t", seconds, "-i", p]
    k = len(plates)
    inputs += ["-f", "rawvideo", "-pix_fmt", "rgba", "-s", size, "-r", FPS,
               "-i", film / f"{name}.rgba", "-loop", 1, "-framerate", FPS,
               "-t", seconds, "-i", mask]
    if k == 2:
        turn = max(t for t, s in sounds if s == "success") + 0.6
        bg = (f"[1]format=rgba,fade=in:st={turn}:d=0.6:alpha=1[b];"
              f"[0][b]overlay=shortest=1[bg];")
    else:
        bg = "[0]null[bg];"
    clip = film / f"{name}.mp4"
    ff(*inputs, "-filter_complex",
       f"{bg}[{k}]format=rgb24[f];[{k + 1}]format=gray[m];"
       f"[f][m]alphamerge[p];[bg][p]overlay={x}:{y}:shortest=1,"
       "format=yuv420p[v]",
       "-map", "[v]", "-r", FPS, "-c:v", "libx264", "-crf", 12, "-preset",
       "veryfast", clip)
    return clip, seconds, sounds


scenes = [compose(n) for n in ("solve", "books", "evening", "home")]
end = film / "end.mp4"
ff("-loop", 1, "-framerate", FPS, "-t", END_SECONDS, "-i", film / "end.png",
   "-pix_fmt", "yuv420p", "-c:v", "libx264", "-crf", 12, end)
scenes.append((end, END_SECONDS, []))

args, graph, cues, at = [], [], [], 0.0
for i, (clip, seconds, sounds) in enumerate(scenes):
    args += ["-i", clip]
    graph.append(f"[{i}]settb=AVTB,fps={FPS},setsar=1,format=yuv420p[s{i}]")
    cues += [(at + t, s) for t, s in sounds]
    if i:
        prev = f"[x{i - 1}]" if i > 1 else "[s0]"
        graph.append(f"{prev}[s{i}]xfade=fade:duration={FADE}:offset={at}[x{i}]")
    at += seconds - FADE
total = at + FADE
last = f"[x{len(scenes) - 1}]"
graph.append(f"{last}fade=out:st={total - .5}:d=0.5,format=yuv420p[v]")

n = len(scenes)
args += ["-i", AUDIO / "music_calm_1.ogg"]
graph.append(f"[{n}]atrim=0:{total},volume=1.0,afade=in:d=0.6,"
             f"afade=out:st={total - 1.6}:d=1.6[a0]")
labels = ["[a0]"]
for i, (t, s) in enumerate(cues, 1):
    f = AUDIO / f"{s.replace('note', 'note_')}.ogg"
    args += ["-i", f if f.exists() else AUDIO / f"{s}.wav"]
    ms = round(t * 1000)
    graph.append(f"[{n + i}]aresample=48000,volume=.85,"
                 f"adelay={ms}:all=1[a{i}]")
    labels.append(f"[a{i}]")
graph.append(f"{''.join(labels)}amix=inputs={len(labels)}:normalize=0:"
             f"duration=first,alimiter=limit=.9,aresample=48000[a]")
ff(*args, "-filter_complex", ";".join(graph), "-map", "[v]", "-map", "[a]",
   "-t", total, "-c:v", "libx264", "-crf", 17, "-preset", "slow", "-c:a", "aac",
   "-b:a", "192k", "-movflags", "+faststart", target)
print(f"{target}: {total:.1f} s")
