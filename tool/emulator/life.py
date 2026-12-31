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
ADS_ONLY = "ads-only" in sys.argv
R = {}
QUOTES = ["WHERETHEREISAWILLTHEREISAWAY"]
for f in glob.glob(quotes_dir + "/*.json"):
    QUOTES += [re.sub("[^A-Z]", "", q["text"].upper()) for q in json.load(open(f))]


def bad(stage, needed_alive=True):
    p = problems()
    for line in adb("logcat", "-d", "-v", "brief").splitlines():
        if re.search(r"/(Ads|flutter|UserMessagingPlatform|GMA)", line):
            log("   >", line[:260])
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

# The system may destroy the screen the moment the player leaves it (the
# developer option "Don't keep activities" does it every time): the Dart side is
# gone while the process, and the sound engine in it, live on. That is the only
# known way to the one crash players ever reported.
def sound(stage):
    out = sh("dumpsys audio | grep -i 'state:' | tail -4")
    pid = sh(f"pidof {PKG}").strip()
    log(f"-- sound {stage}: pid {pid}")
    for line in out.splitlines():
        log("   ", line.strip()[:220])


if not ADS_ONLY:
    sound("while playing")
    sh("settings put global always_finish_activities 1")
    log("root:", adb("root").strip())
    time.sleep(4)
    adb("wait-for-device")
    sh("setprop sys.boot_completed 0; stop; sleep 3; start")
    for _ in range(60):
        time.sleep(3)
        if sh("getprop sys.boot_completed").strip() == "1":
            break
    time.sleep(25)
    sh("input keyevent 82")
    adb("logcat", "-c")
    launch(8)
    for i in range(3):
        sh("input keyevent KEYCODE_HOME")
        time.sleep(1 + i)
        log("left", i, "pid", sh(f"pidof {PKG}").strip(),
            "activities", sh(f"dumpsys activity activities | grep -c 'Hist.*{PKG}'").strip())
        launch(8)
        log("back", i, "pid", sh(f"pidof {PKG}").strip())
    bad("screen destroyed and reopened x3")
    sound("after reopening")
    sh("input keyevent KEYCODE_HOME")
    time.sleep(2)
    sound("just left")
    time.sleep(200)
    sound("200 s later")
    bad("destroyed and left alone", needed_alive=False)
    launch(9)
    shot("reopened-after-destroy")
    bad("reopen after that")
    sh("settings put global always_finish_activities 0")

# 5. Solve on until the ads begin.
sh(f"am force-stop {PKG}")
launch(12)
tap("^Play$", 5)
for n in range(2, 12):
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
