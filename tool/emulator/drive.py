"""Small helpers that drive the installed app through adb and look at it."""
import base64
import io
import re
import subprocess
import sys
import time
import xml.etree.ElementTree as ET

from PIL import Image

PKG = "io.github.tahir94510.quotecrack"
SHOTS = []


def adb(*a, check=False, binary=False, timeout=120):
    r = subprocess.run(["adb", *a], capture_output=True, timeout=timeout)
    if check and r.returncode:
        raise SystemExit(f"adb {a} failed: {r.stderr.decode()} {r.stdout.decode()}")
    return r.stdout if binary else r.stdout.decode(errors="replace")


def sh(cmd, **k):
    return adb("shell", cmd, **k)


def log(*a):
    print(*a, flush=True)


def shot(name, width=360):
    png = adb("exec-out", "screencap", "-p", binary=True)
    try:
        im = Image.open(io.BytesIO(png)).convert("RGB")
    except Exception as e:  # noqa: BLE001
        log("shot failed", name, e)
        return
    im.thumbnail((width, width * 3))
    b = io.BytesIO()
    im.save(b, "JPEG", quality=55, optimize=True)
    SHOTS.append((name, base64.b64encode(b.getvalue()).decode()))
    log("shot", name)


def print_shots():
    for name, b in SHOTS:
        log(f"@@SHOT {name}")
        for i in range(0, len(b), 4000):
            log("@@" + b[i:i + 4000])
        log("@@END")


def nodes():
    for _ in range(4):
        sh("uiautomator dump /sdcard/ui.xml")
        x = sh("cat /sdcard/ui.xml")
        if "<hierarchy" in x:
            break
        time.sleep(1.5)
    else:
        return []
    out = []
    for n in ET.fromstring(x[x.index("<?xml"):]).iter("node"):
        t = (n.get("text") or "") + "|" + (n.get("content-desc") or "")
        l, t0, r, b = map(int, re.findall(r"-?\d+", n.get("bounds")))
        if t != "|":
            out.append((t.strip("|").replace("\n", " / "), (l + r) // 2, (t0 + b) // 2,
                        n.get("clickable") == "true"))
    return out


def dump(title):
    log(f"--- {title}")
    for t, x, y, c in nodes():
        log(f"   {'*' if c else ' '} {x},{y} {t[:110]}")


def tap(pattern, wait=2.0, optional=False):
    for t, x, y, _ in nodes():
        if re.search(pattern, t, re.I):
            sh(f"input tap {x} {y}")
            time.sleep(wait)
            log("tap", repr(t[:50]))
            return True
    log("NOT FOUND" if not optional else "not shown", pattern)
    return False


def alive():
    return bool(sh(f"pidof {PKG}").strip())


def problems():
    bad = []
    for line in adb("logcat", "-d", "-v", "brief").splitlines():
        if "EGL Error: Success" in line or "LoadedApk" in line:
            continue  # the emulator's own noise
        if re.search(r"FATAL EXCEPTION|ANR in " + PKG + r"|E/flutter|Fatal signal|"
                     r"Unable to instantiate|ClassNotFoundException.*" + PKG, line):
            bad.append(line[:300])
    crash = adb("logcat", "-b", "crash", "-d")
    if PKG in crash:
        bad += crash.splitlines()[:60]
    return bad


def launch(wait=12):
    out = sh(f"am start -W -n {PKG}/.MainActivity")
    log("launch", " ".join(out.split()))
    time.sleep(wait)
    if not alive():
        log("!!! NOT RUNNING after launch")
        return False
    return True


def verdict(stage):
    bad = problems()
    log(f"== {stage}: running={alive()} problems={len(bad)}")
    for b in bad[:40]:
        log("   ", b)
    return alive() and not bad


def version():
    v = sh(f"dumpsys package {PKG}")
    return " ".join(re.findall(r"versionCode=\d+|versionName=\S+", v)[:2])


def fail(msg):
    log("FAILED:", msg)
    print_shots()
    sys.exit(1)
