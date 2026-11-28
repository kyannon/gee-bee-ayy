#!/usr/bin/env python3
"""wide.c -> wide.s (committed; patch.py assembles it). Run after changing wide.c."""
import os, subprocess, re
d = os.path.dirname(os.path.abspath(__file__))
src, out = os.path.join(d, "wide.c"), os.path.join(d, "wide.s")
subprocess.run(["clang", "--target=arm-none-eabi", "-mcpu=arm7tdmi", "-mthumb", "-O2", "-ffreestanding",
                "-fno-builtin", "-fno-asynchronous-unwind-tables", "-fno-ident", "-S", src, "-o", out], check=True)
s = open(out).read()
# keep code only: drop file/attribute/section directives that clash with wslib's wrapper
keep = []
for l in s.splitlines():
    t = l.strip()
    if t.startswith((".file", ".eabi_attribute", ".section", ".text", ".syntax", ".cpu", ".arch", ".fpu",
                     ".addrsig", ".size", ".type", ".ident")) or t.startswith("@") and not keep:
        continue
    keep.append(l)
open(out, "w").write("@ generated from wide.c by mkasm.py: don't edit\n" + "\n".join(keep) + "\n")
print("wrote", out)
