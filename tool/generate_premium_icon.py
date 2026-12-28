#!/usr/bin/env python3
"""Draws the picture Google Play shows beside the Premium purchase: the two
extra books, black and crimson cloth with gold foil, on the game's green.

Usage: python3 tool/generate_premium_icon.py  (requires Pillow)
Output: store_assets/premium_icon_512.png  (32-bit PNG, no text)
"""
import math
from pathlib import Path

from PIL import Image, ImageDraw

from generate_icons import ICON_BOTTOM, ICON_GOLD, ICON_TOP

OUT = Path(__file__).resolve().parent.parent / "store_assets/premium_icon_512.png"
S = 2048
W, H = 760, 1060  # one book


def book(cloth, spine, emblem):
    im = Image.new("RGBA", (W, H))
    d = ImageDraw.Draw(im)
    d.rounded_rectangle([0, 0, W - 1, H - 1], 46, fill=cloth)
    d.rounded_rectangle([0, 0, 96, H - 1], 46, fill=spine)
    d.rectangle([50, 0, 96, H - 1], fill=spine)
    for inset, w in ((52, 12), (82, 5)):
        d.rounded_rectangle([96 + inset, inset, W - inset, H - inset], 22,
                            outline=ICON_GOLD, width=w)
    emblem(d, (96 + W) / 2, H / 2)
    return im


def heart(d, x, y, r=170):
    pts = []
    for i in range(361):
        t = math.radians(i)
        pts.append((x + r * math.sin(t) ** 3,
                    y - r * (13 * math.cos(t) - 5 * math.cos(2 * t)
                             - 2 * math.cos(3 * t) - math.cos(4 * t)) / 16))
    d.polygon(pts, fill=ICON_GOLD)


def laurel(d, x, y, r=170):
    for side in (-1, 1):
        for k in range(7):
            a = math.radians(100 + k * 24) if side < 0 else math.radians(80 - k * 24)
            cx, cy = x + r * math.cos(a), y + r * math.sin(a)
            lean = a + side * -1.05
            for turn in (0, side * 1.25):
                b = lean + turn
                leaf = []
                for i in range(41):
                    t = i / 40
                    wdt = 24 * math.sin(math.pi * t)
                    leaf.append((cx + 88 * t * math.cos(b) - wdt * math.sin(b),
                                 cy + 88 * t * math.sin(b) + wdt * math.cos(b)))
                for i in range(40, -1, -1):
                    t = i / 40
                    wdt = -24 * math.sin(math.pi * t)
                    leaf.append((cx + 88 * t * math.cos(b) - wdt * math.sin(b),
                                 cy + 88 * t * math.sin(b) + wdt * math.cos(b)))
                d.polygon(leaf, fill=ICON_GOLD)


def main():
    im = Image.new("RGBA", (S, S))
    d = ImageDraw.Draw(im)
    for y in range(S):
        k = y / S
        d.line([(0, y), (S, y)], fill=tuple(
            round(a + (b - a) * k) for a, b in zip(ICON_TOP, ICON_BOTTOM)) + (255,))
    pair = ((book((29, 27, 25), (17, 16, 15), laurel), 9, (S // 2 - 290, S // 2 - 10)),
            (book((138, 38, 58), (104, 26, 42), heart), -9, (S // 2 + 270, S // 2 + 30)))
    for b, deg, (x, y) in pair:
        r = b.rotate(deg, Image.BICUBIC, expand=True)
        shade = Image.new("RGBA", r.size, (0, 0, 0, 0))
        shade.putalpha(r.getchannel("A").point(lambda a: a * 70 // 255))
        im.alpha_composite(shade, (x - r.width // 2 + 14, y - r.height // 2 + 26))
        im.alpha_composite(r, (x - r.width // 2, y - r.height // 2))
    im.resize((512, 512), Image.LANCZOS).save(OUT, optimize=True)


if __name__ == "__main__":
    main()
