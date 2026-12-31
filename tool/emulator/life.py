"""Release build on one Android version: leaving and reopening the game, big
text, solving levels until the ads start, a rewarded video, an interstitial.

  python3 tool/emulator/life.py new.apk quotes_dir
"""
import glob
import json
import re
import sys
import time

from drive import (PKG, adb, alive, dump, launch, log, nodes, print_shots,
                   problems, sh, shot, tap)

apk, quotes_dir = sys.argv[1:3]
R = {}
QUOTES = []
for f in glob.glob(quotes_dir + "/*.json"):
    QUOTES += [re.sub("[^A-Z]", "", q["text"].upper()) for q in json.load(open(f))]


def bad(stage, needed_alive=True):
    p = problems()
    log(f"== {stage}: running={alive()} problems={len(p)}")
    for line in p[:25]:
        log("   ", line)
    adb("logcat", "-c")
    adb("logcat", "-b", "crash", "-c")
    R[stage] = not p and (alive() or not needed_alive)


def cells():
    out = []
    for t, x, y, _ in nodes():
        m = re.match(r"Clue (\d+), (?:empty|answer (\w)|.*?(\w)$)", t)
        if m:
            out.append((round(y / 40), x, y, m.group(1), m.group(2)))
    out.sort(key=lambda c: (c[2] // 60, c[1]))
    return out


def solve():
    c = cells()
    if not c:
        return False
    pat = re.compile("".join(l or "." for *_, l in c))
    hit = [q for q in QUOTES if len(q) == len(c) and pat.fullmatch(q)]
    log("board", pat.pattern, "->", hit[:2])
    if not hit:
        return False
    keys = {t: (x, y) for t, x, y, _ in nodes() if re.fullmatch("[A-Z]", t)}
    done = set()
    for i, (_, x, y, clue, letter) in enumerate(c):
        if letter or clue in done:
            continue
        done.add(clue)
        kx, ky = keys[hit[0][i]]
        sh(f"input tap {x} {y}; sleep 0.3; input tap {kx} {ky}")
        time.sleep(0.5)
    time.sleep(4)
    return any("Continue" in t or "Share this quote" in t for t, *_ in nodes())


def top():
    a = sh("dumpsys activity activities | grep -E 'ResumedActivity|topResumed' | head -3")
    return " ".join(a.split())[:200]


log("### device", sh("getprop ro.build.version.release").strip(), sh("getprop ro.build.version.sdk").strip())
adb("install", "-r", apk, check=True, timeout=300)
sh(f"pm clear {PKG}")
adb("logcat", "-c")
launch(14)
bad("first launch")

# 1. Leaving with Back and coming back, the way people really do it.
if solve():
    log("level 1 solved")
shot("solved-1")
tap("Back to menu", 4)
bad("menu")
for i in range(4):
    sh("input tap 10 10")
    for _ in range(3):
        if PKG not in top():
            break
        sh("input keyevent KEYCODE_BACK")
        time.sleep(1.5)
    log("after back:", "process", alive(), top())
    if i % 2:
        time.sleep(4)
    launch(9)
    if i == 0:
        shot("reopened")
bad("back and reopen x4")

# 2. Left with Back while the music plays: the track ends about 3 minutes later.
sh("input keyevent KEYCODE_BACK")
time.sleep(2)
if PKG in top():
    sh("input keyevent KEYCODE_BACK")
pid = sh(f"pidof {PKG}").strip()
time.sleep(260)
log("pid", pid, "->", sh(f"pidof {PKG}").strip())
bad("left alone 4 minutes", needed_alive=False)
launch(9)
bad("reopen after that")

# 3. Home button, killed in the background, reopened.
sh("input keyevent KEYCODE_HOME")
time.sleep(3)
sh(f"am kill {PKG}")
launch(10)
bad("killed and reopened")

# 4. Big text, small and large screens.
for name, cmd, undo in (
    ("font 1.5", "settings put system font_scale 1.5", "settings put system font_scale 1.0"),
    ("small phone", "wm size 720x1280; wm density 320", "wm size reset; wm density reset"),
    ("tablet", "wm size 1600x2560; wm density 320", "wm size reset; wm density reset"),
):
    sh(cmd)
    launch(8)
    shot("screen-" + name.replace(" ", "-"))
    bad(name)
    sh(undo)
time.sleep(3)

# 5. Solve on until the ads begin.
sh(f"am force-stop {PKG}")
launch(12)
tap("^Play$", 5)
for n in range(2, 14):
    if not solve():
        log("could not solve board", n)
        shot(f"stuck-{n}")
        dump("stuck")
        break
    log("solved", n)
    if n == 4:
        shot("solved-4")
    tap("Continue", 7)
    if not cells():
        shot(f"after-{n}")
        dump(f"after solve {n}")
        log("top", top())
        if "AdActivity" in top():
            R["interstitial"] = True
            time.sleep(8)
            shot("interstitial")
            for _ in range(6):
                if not tap("close|skip|continue to app|×", 3, optional=True):
                    sh("input keyevent KEYCODE_BACK")
                    time.sleep(3)
                if "AdActivity" not in top():
                    break
            log("ad closed", top())
            time.sleep(3)
            break
bad("solving on")
dump("before the hints sheet")
if tap("^Hints", 3):
    shot("hint-sheet")
    dump("hint sheet")
    before = [t for t, *_ in nodes() if "hint" in t.lower()][:4]
    if tap("Watch a video for", 9):
        log("top", top())
        R["rewarded opens"] = "AdActivity" in top()
        shot("rewarded")
        dump("rewarded")
        time.sleep(35)
        shot("rewarded-end")
        for _ in range(6):
            if not tap("close|×", 3, optional=True):
                sh("input keyevent KEYCODE_BACK")
                time.sleep(3)
            if "AdActivity" not in top():
                break
        time.sleep(3)
        shot("rewarded-back")
        dump("after the video")
bad("ads")
for line in adb("logcat", "-d", "-s", "Ads:*").splitlines()[-40:]:
    log("   ", line[:200])
log("### LIFE", json.dumps(R))
print_shots()
