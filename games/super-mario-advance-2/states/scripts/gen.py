#!/usr/bin/env python3
"""Writes the state scripts (NAME.txt, GBA DS harness commands) for Super Mario Advance 2.

Run it after changing it: python3 gen.py. Every script starts from power-on with a
new game (File A). Moments deep in a level are reached by a "ghost walk": Mario's X
and Y (0x03003FB8/FD0, 0x03003FBC/FD4) are written every frame, so he glides above
the enemies and the camera follows him as if he were running.
"""
import os

BOOT = """# boot: logos, game select (Super Mario World), title
wait 300
tap START
wait 60
tap START
wait 60
tap A
wait 60
tap A
wait 90
tap A
wait 120"""
FILE = BOOT + """
# title -> Choose a File (File A, new)
wait 30
tap A
wait 60"""
INTRO = FILE + """
tap A
wait 60
tap A
wait 60"""
MAP = INTRO + """
# intro message, then Yoshi's House on the map
tap A
wait 90
tap A
wait 120
tap A
wait 120
tap A
wait 180
tap A
wait 180
wait 60"""
YI1 = MAP + """
# Yoshi's Island 1
hold LEFT 10
wait 90
tap A
wait 175"""


def ghost(x0, x1, step, y=0x110):
    out = [f"# ghost walk: Mario from X {x0} to {x1}, {abs(step)} px a frame, at height {y}"]
    x = x0
    while (x <= x1) if step > 0 else (x >= x1):
        out += [f"poke 0x03003fb8 2 {x}", f"poke 0x03003fd0 2 {x}",
                f"poke 0x03003fbc 2 {y}", f"poke 0x03003fd4 2 {y}", "wait 1"]
        x += step
    return "\n".join(out)


STATES = {
    "01-title": BOOT + "\nwait 200",
    "02-file-select": FILE,
    "03-intro-message": INTRO,
    "04-map-yoshis-house": MAP,
    "05-yi1-start": YI1,
    "06-yi1-left-edge": YI1 + "\n# walk back to the level's left edge\nhold LEFT 40\nwait 20",
    "07-yi1-fast-scroll": YI1 + "\n" + ghost(16, 900, 6) + "\n" + ghost(900, 960, 6),
    "08-yi1-banzai-bill": YI1 + "\n" + ghost(16, 560, 4),
    "09-yi1-rex-group": YI1 + "\n" + ghost(16, 2600, 6) + "\n" + ghost(2600, 2780, 2),
    "10-yi1-right-edge": YI1 + "\n" + ghost(16, 4980, 8) + "\nwait 4",
    "11-pause": YI1 + "\n" + ghost(16, 1200, 6) + "\nwait 30\ntap START\nwait 30",
}

here = os.path.dirname(os.path.abspath(__file__))
for name, body in STATES.items():
    open(os.path.join(here, name + ".txt"), "w").write(body + "\n")
print(" ".join(STATES))
