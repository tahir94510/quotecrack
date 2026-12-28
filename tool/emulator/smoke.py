"""Opens the release build on an emulator: fresh, and over the old version.

  python3 tool/emulator/smoke.py old.apk new.apk
"""
import sys
import time

from drive import (PKG, adb, dump, launch, log, print_shots, sh, shot, tap,
                   verdict, version)

old, new = sys.argv[1:3]
ok = {}

log("### device", sh("getprop ro.build.version.release").strip(),
    sh("getprop ro.product.cpu.abilist").strip(), sh("wm size").strip())

# 1. fresh install of the new version
adb("logcat", "-c")
log(adb("install", new, check=True, timeout=300).strip(), version())
launch(3)
shot("new-1-launch")
time.sleep(12)
shot("new-2-first")
dump("new, first screen")
ok["fresh"] = verdict("fresh install")
adb("uninstall", PKG)

# 2. the old version, used a little
adb("logcat", "-c")
log(adb("install", old, check=True, timeout=300).strip(), version())
launch(15)
shot("old-1-first")
dump("old, first screen")
tap("^Next$")
tap("^Next$")
tap("Try one")
time.sleep(3)
shot("old-2-tutorial")
dump("old, tutorial")
verdict("old version")
sh("input keyevent KEYCODE_HOME")
time.sleep(3)

# 3. the new version over it
adb("logcat", "-c")
log(adb("install", "-r", new, check=True, timeout=300).strip(), version())
launch(15)
shot("up-1-first")
dump("after upgrade")
ok["upgrade"] = verdict("upgrade")

log("### RESULT", ok)
print_shots()
sys.exit(0 if all(ok.values()) else 1)
