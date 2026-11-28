# Patches

The built widescreen patches, one folder per game code (the same layout as GBA DS's
own `widescreen/` folder, so GBA DS can download from here):

- `CODE/<Title> (16-9).ips`, `(16-10)`, `(4-3)`: built by `tools/wsp.py build` from
  `games/<slug>/patch.py`; never edited by hand.
- `CODE/dumps.txt`: the CRC32s of the ROM files the patches fit.
- `index.txt`: the list GBA DS reads (`tools/wsp.py index`).
