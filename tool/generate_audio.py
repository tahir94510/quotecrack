#!/usr/bin/env python3
"""Renders every sound in Quotecrack from recordings of a real grand piano.

Source samples: Salamander Grand Piano V3 by Alexander Holm, 48 kHz recordings
of a Yamaha C5 (credits: assets/audio/CREDITS.txt). Nothing here is synthesized:
effects and music are the same instrument in the same room, so the game sounds
like one place, and every effect is tuned to G major pentatonic so it never
clashes with what is playing.

Music is public-domain repertoire, played slowly and softly:
  1 J. S. Bach, Prelude in C major, BWV 846
  2 J. Pachelbel, Canon (piano reduction)
  3 J. S. Bach, chorale settings BWV 244.54, 140.7
  4 "Greensleeves", traditional
  5 J. S. Bach, chorale settings BWV 26.6, 227.1
  6 F. Schubert, Der Lindenbaum (theme)

Needs numpy, scipy, soundfile, music21 (its corpus holds the Bach and Schubert
scores). Usage: python3 tool/generate_audio.py <samples dir v4> <samples dir v8>
"""

import sys
from pathlib import Path

import numpy as np
import soundfile as sf
from scipy.signal import butter, fftconvolve, resample_poly, sosfilt

SR = 44100
OUT = Path(__file__).resolve().parent.parent / "assets/audio"
SOFT, FIRM = Path(sys.argv[1]), Path(sys.argv[2])
rng = np.random.default_rng(1722)
NAMES = {0: "C", 3: "D#", 6: "F#", 9: "A"}
_cache = {}


def sample(midi, firm):
    """The recorded note nearest to [midi], shifted at most one semitone."""
    key = (midi, firm)
    if key in _cache:
        return _cache[key]
    base = min(
        (m for m in range(21, 109) if m % 12 in NAMES), key=lambda m: abs(m - midi)
    )
    name = f"{NAMES[base % 12]}{base // 12 - 1}v{8 if firm else 4}.ogg"
    x, rate = sf.read((FIRM if firm else SOFT) / name)
    ratio = 2 ** ((midi - base) / 12) * rate / SR
    n = int(len(x) / ratio)
    pos = np.arange(n) * ratio
    y = np.stack([np.interp(pos, np.arange(len(x)), x[:, c]) for c in (0, 1)], 1)
    # Trim the silence before the hammer.
    start = np.argmax(np.abs(y).max(1) > 0.004 * np.abs(y).max())
    y = y[max(0, start - 60):]
    _cache[key] = y
    return y


def play(buf, t, midi, dur, vel, firm=False, release=0.35):
    y = sample(int(midi), firm)
    n = min(len(y), int((dur + release) * SR))
    y = y[:n].copy() * vel
    r = min(int(release * SR), n)
    y[-r:] *= np.cos(np.linspace(0, np.pi / 2, r))[:, None] ** 2
    a = 40
    y[:a] *= np.linspace(0, 1, a)[:, None]
    i = int(t * SR)
    end = min(len(buf), i + n)
    if end > i:
        buf[i:end] += y[: end - i]


def room(x, seconds=1.9, wet=0.2):
    n = int(seconds * SR)
    t = np.arange(n) / SR
    ir = rng.standard_normal((n, 2)) * np.exp(-t * 6.9 / seconds)[:, None]
    ir = sosfilt(butter(2, [180, 3600], "band", fs=SR, output="sos"), ir, axis=0)
    ir[: int(0.012 * SR)] = 0
    ir /= np.sqrt((ir**2).sum(0))
    tail = np.zeros((n, 2))
    src = np.concatenate([x, tail])
    w = np.stack([fftconvolve(src[:, c], ir[:, c])[: len(src)] for c in (0, 1)], 1)
    return src + wet * w


def edges(x, fade_in=0.0, fade_out=0.05):
    if fade_in:
        n = int(fade_in * SR)
        x[:n] *= (0.5 - 0.5 * np.cos(np.linspace(0, np.pi, n)))[:, None]
    n = int(fade_out * SR)
    x[-n:] *= (0.5 + 0.5 * np.cos(np.linspace(0, np.pi, n)))[:, None]
    x[0] = 0
    x[-1] = 0
    return x


# ------------------------------------------------------------------ effects
def effect(name, notes, length, peak, wet=0.14, ogg=False, mono=True):
    buf = np.zeros((int(length * SR), 2))
    for t, midi, dur, vel, firm in notes:
        play(buf, t, midi, dur, vel, firm, release=0.25)
    x = room(buf, 0.9, wet)[: len(buf)]
    x = edges(x, 0, min(0.35, length * 0.5))
    x *= peak / np.abs(x).max()
    if mono:
        x = x.mean(1)
        x *= peak / np.abs(x).max()
    ext = "ogg" if ogg else "wav"
    kw = {} if ogg else {"subtype": "PCM_16"}
    sf.write(OUT / f"{name}.{ext}", x, SR, **kw)


def effects():
    # G major pentatonic, G4 upward. A right letter plays the next step, so a
    # run of good guesses climbs like a little tune.
    scale = [67, 69, 71, 74, 76, 79, 81, 83, 86, 88, 91, 93]
    for i, m in enumerate(scale):
        effect(f"note_{i}", [(0, m, 0.7, 1, False)], 1.0, 0.42, ogg=True)
    # The key itself: the wooden knock of a hammer, almost no pitch.
    x = sample(91, False)[: int(0.055 * SR)].mean(1)
    x = sosfilt(butter(2, [500, 5200], "band", fs=SR, output="sos"), x)
    x *= np.exp(-np.arange(len(x)) / SR * 62)
    n = 300
    x[-n:] *= np.linspace(1, 0, n)
    x[:12] *= np.linspace(0, 1, 12)
    x[0] = x[-1] = 0
    sf.write(OUT / "tap.wav", x / np.abs(x).max() * 0.30, SR, subtype="PCM_16")
    # Wrong: two low, close notes, muted. A shrug, not a buzzer.
    effect("conflict", [(0, 50, 0.12, 1, False), (0.09, 49, 0.16, 0.8, False)], 0.5, 0.36)
    effect("word", [(0, 79, 0.5, 0.8, False), (0.09, 83, 0.6, 0.9, False)], 1.0, 0.42)
    effect("hint", [(0, 74, 0.5, 0.7, False), (0.1, 81, 0.5, 0.7, False), (0.2, 86, 0.8, 0.8, False)], 1.25, 0.40)
    solve = [(0, 55, 1.8, 0.8, True), (0, 62, 1.8, 0.6, True)]
    solve += [(0.10 * i, m, 1.8 - 0.1 * i, 0.55 + 0.05 * i, True) for i, m in enumerate([67, 71, 74, 79, 83])]
    solve += [(0.62, 86, 1.6, 0.9, True), (0.62, 79, 1.6, 0.6, True)]
    effect("success", solve, 2.6, 0.62, wet=0.22, mono=False)
    ach = [(0, 60, 1.2, 0.7, True), (0, 67, 0.4, 0.6, True), (0.16, 72, 0.4, 0.7, True), (0.32, 76, 1.2, 0.8, True), (0.48, 79, 1.2, 0.9, True)]
    effect("achievement", ach, 1.7, 0.55, wet=0.2, mono=False)


# -------------------------------------------------------------------- music
def render(events, name, total=None, level=0.23):
    """events: (start, midi, duration, velocity) in seconds."""
    end = total or max(t + d for t, _, d, _ in events) + 1.5
    buf = np.zeros((int((end + 0.6) * SR), 2))
    for t, m, d, v in events:
        t = 0.35 + max(0, t + rng.normal(0, 0.009))
        play(buf, t, m, d, v * rng.uniform(0.92, 1.05), False, release=0.55)
    # Felt over the strings: take the bite off, keep the wood.
    buf = sosfilt(butter(1, 3000, "low", fs=SR, output="sos"), buf, axis=0)
    x = room(buf, 2.4, 0.26)
    x -= x.mean(0)
    rms = np.sqrt((x[SR : -3 * SR] ** 2).mean())
    x *= level / rms / 2.2
    x = np.tanh(x * 1.1) / 1.1
    x = edges(x, 0.4, 3.2)
    # In blocks: libsndfile's Vorbis encoder overflows its stack on long writes.
    with sf.SoundFile(OUT / f"{name}.ogg", "w", SR, 2, format="OGG", subtype="VORBIS", compression_level=0.85) as f:
        for i in range(0, len(x), 8192):
            f.write(x[i : i + 8192].astype(np.float32))
    print(name, round(len(x) / SR, 1), "s", "peak", round(np.abs(x).max(), 2))


def score(path, bpm, pedal=0.0, transpose=0, repeat=1, melody=1.25, others=0.72, until=None):
    from music21 import corpus

    s = corpus.parse(path)
    parts = s.parts if len(s.parts) else [s]
    beat = 60 / bpm
    out, length = [], 0
    for pi, p in enumerate(parts):
        flat = p.flatten().stripTies()
        for n in flat.notes:
            if getattr(n.duration, "isGrace", False):
                continue
            o, d = float(n.offset), float(n.quarterLength)
            if until and o >= until:
                continue
            length = max(length, o + d)
            for q in n.pitches:
                # Long arcs of four beats; the top part sings.
                arc = 0.86 + 0.14 * np.sin(np.pi * ((o % 8) / 8))
                v = (melody if pi == 0 else others) * arc * 0.55
                out.append((o * beat, q.midi + transpose, d * beat * 0.98 + pedal, v))
    if until:
        length = until
    full = []
    for r in range(repeat):
        full += [(t + r * (length * beat + 0.8), m, d, v) for t, m, d, v in out]
    return full, repeat * (length * beat + 0.8)


def music():
    # 1 Prelude in C: half pedal, so each bar's harmony blooms and clears.
    ev, _ = score("bach/bwv846", 58, pedal=0.9, until=35 * 4)
    ev = [e for e in ev]
    render(ev, "music_calm_1")

    # 2 Canon: the ground bass, then its best-known variations.
    beat = 60 / 54
    D = lambda s: [{"D3": 50, "A2": 45, "B2": 47, "F#2": 42, "G2": 43}[x] for x in s.split()]
    bass = D("D3 A2 B2 F#2 G2 D3 G2 A2")
    chords = [[62, 66, 69], [61, 64, 69], [62, 66, 71], [61, 66, 69], [62, 67, 71], [62, 66, 69], [62, 67, 71], [61, 64, 69]]
    v1 = [78, 76, 74, 73, 71, 69, 71, 73]
    v2 = [74, 73, 71, 69, 67, 66, 67, 64]
    v3 = [74, 78, 81, 79, 78, 74, 78, 76, 74, 71, 74, 81, 79, 83, 81, 79]
    v4 = [78, 74, 76, 85, 86, 90, 93, 81, 83, 79, 81, 78, 74, 86, 85, 85]
    ev, t = [], 0.0
    plan = [("", None, 0), ("v1", v1, 1), ("v12", v1, 1), ("v3", v3, 2), ("v4", v4, 2), ("end", v1, 1)]
    for tag, mel, div in plan:
        for i in range(8):
            ev.append((t + i * beat * 2, bass[i], beat * 2.05, 0.55))
            for k, c in enumerate(chords[i]):
                ev.append((t + (i * 2 + 0.5 + k * 0.5) * beat, c, beat * 1.4, 0.30))
        if mel:
            step = beat * 2 / div
            for i, m in enumerate(mel):
                ev.append((t + i * step, m, step * 1.05, 0.72))
            if tag in ("v12", "end"):
                for i, m in enumerate(v2):
                    ev.append((t + i * step, m, step * 1.05, 0.45))
        t += 16 * beat
    ev += [(t, m, beat * 4, 0.5) for m in (38, 50, 62, 66, 69, 74)]
    render(ev, "music_calm_2")

    # 3 and 5: four-part chorales, slow, twice through the second time softer.
    def chorales(names, out):
        ev, t = [], 0.0
        for n, bpm, tr in names:
            e, length = score(n, bpm, pedal=0.12, transpose=tr)
            ev += [(a + t, m, d, v) for a, m, d, v in e]
            t += length + 1.2
        render(ev, out)

    chorales([("bach/bwv244.54", 54, 0), ("bach/bwv140.7", 62, 0)], "music_calm_3")

    # 4 Greensleeves in E minor over rolling fifths.
    b = 60 / 92
    A = [(64, 1), (67, 2), (69, 1), (71, 1.5), (73, .5), (71, 1), (69, 2), (66, 1), (62, 1.5), (64, .5), (66, 1), (67, 2), (64, 1), (64, 1.5), (63, .5), (64, 1), (66, 2), (63, 1), (59, 2)]
    A1 = A + [(64, 1), (67, 2), (69, 1), (71, 1.5), (73, .5), (71, 1), (69, 2), (66, 1), (62, 1.5), (64, .5), (66, 1), (67, 1.5), (66, .5), (64, 1), (63, 1.5), (61, .5), (63, 1), (64, 3), (64, 2)]
    C = [(74, 3), (74, 1.5), (73, .5), (71, 1), (69, 2), (66, 1), (62, 1.5), (64, .5), (66, 1), (67, 2), (64, 1), (64, 1.5), (63, .5), (64, 1), (66, 2), (63, 1), (59, 3)]
    C1 = C + [(74, 3), (74, 1.5), (73, .5), (71, 1), (69, 2), (66, 1), (62, 1.5), (64, .5), (66, 1), (67, 1.5), (66, .5), (64, 1), (63, 1.5), (61, .5), (63, 1), (64, 3), (64, 3)]
    Em, G, Dj, Bm, B = (40, 47, 55), (43, 50, 59), (38, 45, 54), (47, 54, 62), (35, 47, 51)
    bassA = [Em, Em, Dj, Dj, Em, Em, B, B, Em, Em, Dj, Dj, Em, B, Em, Em]
    bassC = [G, G, Dj, Dj, Em, Em, B, B, G, G, Dj, Dj, Em, B, Em, Em]
    ev, t = [], 0.0

    def tune(notes, bass, t, up=1):
        o = t - up * b
        for m, d in notes:
            ev.append((o, m, d * b * 1.04, 0.74))
            o += d * b
        for i, ch in enumerate(bass):
            for k, m in enumerate(ch):
                ev.append((t + (i * 3 + k) * b, m, b * (3 - k) * 1.05, 0.40 - 0.05 * k))
        return t + len(bass) * 3 * b

    t = tune(A1, bassA, b)
    t = tune(C1, bassC, t, up=0)
    t = tune([(64, 1)] + A1[1:], bassA, t)
    render(ev, "music_calm_4")

    chorales([("bach/bwv26.6", 58, 0), ("bach/bwv227.1", 58, 0)], "music_calm_5")

    ev, _ = score("schubert/Lindenbaum.xml", 66, pedal=0.15, until=3 * 28)
    render(ev, "music_calm_6")


if __name__ == "__main__":
    effects()
    music()
