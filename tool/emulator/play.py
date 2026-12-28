"""Plays the first puzzle in the release build and lets the daily reminder fire.

  python3 tool/emulator/play.py new.apk
"""
import sys
import time

from drive import (PKG, adb, dump, launch, log, nodes, print_shots, sh, shot,
                   tap, verdict)

adb("install", "-r", sys.argv[1], check=True, timeout=300)
sh(f"pm clear {PKG}")
sh(f"pm grant {PKG} android.permission.POST_NOTIFICATIONS")
adb("logcat", "-c")
launch(14)

# WHERE THERE IS A WILL, THERE IS A WAY: three letters are missing.
for clue, letter in (("20", "W"), ("3", "H"), ("26", "T")):
    tap(f"^Clue {clue}, empty", 0.6)
    tap(f"^{letter}$", 1.0)
time.sleep(5)
shot("play-1-solved")
dump("first puzzle solved")
tap("next|continue", 6)
shot("play-2-next")
dump("after next")
verdict("first puzzle")

sh("input keyevent KEYCODE_BACK")
time.sleep(3)
tap("not now", optional=True)
if not tap("^Settings$", 3, optional=True):
    sh("input keyevent KEYCODE_BACK")
    time.sleep(3)
    dump("where are we")
    tap("^Settings$", 3)
for _ in range(6):
    if any(t.startswith("Remind me daily") and y < 2050 for t, x, y, _ in nodes()):
        break
    sh("input swipe 540 1700 540 900 400")
    time.sleep(1.5)
shot("set-1")
tap("^Remind me daily", 5)
shot("set-2-reminder")
dump("settings, reminder")
sh("input keyevent KEYCODE_HOME")

log(adb("root").strip())
time.sleep(4)
adb("wait-for-device")
log(sh(f"dumpsys alarm | grep -A4 {PKG} | head -12"))
sh("settings put global auto_time 0")
found = False
for hop in range(16):
    now = int(sh("date +%s").strip())
    sh(f"date @{now + 7200} >/dev/null; am broadcast -a android.intent.action.TIME_SET >/dev/null")
    time.sleep(5)
    if PKG in sh("dumpsys notification --noredact | grep 'NotificationRecord('"):
        found = True
        log("reminder arrived after hop", hop + 1, sh("date").strip())
        break
log("### NOTIFICATION", found)
log(sh(f"dumpsys notification --noredact | grep -A25 'NotificationRecord(.*{PKG}' | grep -iE 'icon|color|title|text|channel' | head -20"))
sh("input keyevent KEYCODE_WAKEUP; wm dismiss-keyguard")
for mode in ("no", "yes"):
    sh(f"cmd uimode night {mode}")
    time.sleep(3)
    sh("cmd statusbar collapse")
    time.sleep(2)
    shot(f"home-night-{mode}", 540)
    sh("cmd statusbar expand-notifications")
    time.sleep(3)
    shot(f"shade-night-{mode}", 720)
dump("shade")
sh("cmd statusbar collapse")
ok = verdict("reminder")
log("### PLAY", ok, found)
print_shots()
