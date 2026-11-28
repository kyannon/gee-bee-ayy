# State scripts

One file per state, `NAME.txt`, holding GBA DS harness commands (`wait N`,
`hold KEYS N`, `load PATH`, `poke ADDR LEN VAL`...; see `tools/harness.c` in
gba-ds). `tools/wsp.py state SLUG NAME --ratio 16:9` runs it on the patched ROM
from power-on (or from `--from STATE`) and saves `states/16-9/NAME.ss` plus its
wide preview `NAME.png`. Keep the script: states are made again from it when the
patch changes.
