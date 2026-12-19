"""Capture only the Vivado main window owned by this waveform replay."""
import re
import subprocess
import sys
from pathlib import Path

pid, image = sys.argv[1:]
tree = subprocess.check_output(["xwininfo", "-root", "-tree"], text=True)
for window in re.finditer(r'(0x[0-9a-f]+) "[^"\n]*Vivado 2023\.2"[^\n]*? (\d+)x(\d+)\+', tree):
    wid, width, height = window.groups()
    if int(width) < 900 or int(height) < 500:
        continue
    owner = subprocess.check_output(["xprop", "-id", wid, "_NET_WM_PID"], text=True)
    if owner.rstrip().endswith("= " + pid):
        subprocess.run(["xwd", "-silent", "-id", wid, "-out", str(Path(image))], check=True)
        break
else:
    raise RuntimeError("Cannot locate this Vivado waveform window")
