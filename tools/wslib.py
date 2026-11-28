"""Gee Bee Ayy: the library behind tools/wsp.py.

Everything needed to turn a game's fixes (games/<slug>/patch.py) into GBA DS
widescreen patches:

- the GBA DS marker (the 32-byte block GBA DS looks for in the ROM as played;
  format copied from kyannon/gba-ds tools/widescreen.py, docs/WIDESCREEN.md),
- IPS writing (records merged, split at 64 KB, the 'EOF' offset dodged),
- Patch: the object a game's patch.py writes its fixes through (checked
  writes, free-space allocation, Thumb/ARM assembly with clang + ld.lld,
  BL hooks),
- the patches/ folder's index.txt, in the same format as gba-ds's
  widescreen/index.txt, so GBA DS can download from this repository
  (GBADS_WIDE_URL=https://raw.githubusercontent.com/kyannon/gee-bee-ayy/main/patches/).
"""
import hashlib
import importlib.util
import json
import os
import re
import shutil
import struct
import subprocess
import tempfile
import zipfile
import zlib

ROOT = os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), ".."))
GAMES = os.path.join(ROOT, "games")
PATCHES = os.path.join(ROOT, "patches")
BUILD = os.path.join(ROOT, "build")
ROMS = os.path.join(ROOT, "roms")

# ---------------------------------------------------------------- the marker

MAGIC = b"GBADS-WIDESCREEN"
GBA_W, GBA_H = 240, 160
MARGIN_MAX = 64  # gba-ds emu.h WIDE_MARGIN_MAX
RATIOS = ["16:9", "16:10", "4:3"]  # the order every game is worked in


def parse_ratio(s):
    a, _, b = str(s).partition(":")
    num, den = int(a), int(b)
    if not (0 < num < 256 and 0 < den < 256):
        raise ValueError(f"bad ratio {s}")
    return num, den


def picture(num, den):
    """The picture for a ratio: one axis widened, the other the GBA's own (as gba-ds)."""
    if num * GBA_H >= den * GBA_W:
        w = round(GBA_H * num / den)
        w -= (w - GBA_W) % 2
        h = GBA_H
    else:
        h = round(GBA_W * den / num)
        h -= (h - GBA_H) % 2
        w = GBA_W
    if (w - GBA_W) // 2 > MARGIN_MAX or (h - GBA_H) // 2 > MARGIN_MAX:
        raise ValueError(f"{num}:{den} needs margins wider than {MARGIN_MAX} pixels")
    return w, h


def marker(num, den):
    w, h = picture(num, den)
    return MAGIC + struct.pack("<BBBBHH8x", 1, num, den, 0, w, h)


def find_marker(data):
    at = data.find(MAGIC)
    while at >= 0:
        b = data[at:at + 32]
        if len(b) == 32:
            ver, num, den, _f, w, h = struct.unpack("<BBBBHH", b[16:24])
            if ver == 1 and num and den:
                return at, num, den, w, h
        at = data.find(MAGIC, at + 1)
    return None


def ratio_dash(r):
    return r.replace(":", "-")


# ---------------------------------------------------------------- IPS

IPS_EOF = 0x454F46
IPS_LIMIT = 0x1000000


def ips_from_ranges(new, ranges):
    """An IPS writing new[a:b] for each (a, b) in ranges (merged, chunked)."""
    rs = sorted(ranges)
    merged = []
    for a, b in rs:
        if merged and a <= merged[-1][1]:
            merged[-1][1] = max(merged[-1][1], b)
        else:
            merged.append([a, b])
    out = bytearray(b"PATCH")
    for a, b in merged:
        while a < b:
            if a == IPS_EOF:
                a -= 1  # an offset reading 'EOF' would end the patch: start a byte early
            n = min(b - a, 0xFFFF)
            if a + n > IPS_LIMIT:
                raise ValueError(f"IPS can't write past 16 MB (0x{a:X}): use space lower in the ROM")
            out += a.to_bytes(3, "big") + n.to_bytes(2, "big") + bytes(new[a:a + n])
            a += n
    return bytes(out + b"EOF")


def ips_apply(src, p):
    if not p.startswith(b"PATCH"):
        raise ValueError("not an IPS patch")
    rom = bytearray(src)
    i = 5
    while True:
        off = p[i:i + 3]
        if off == b"EOF":
            break
        o = int.from_bytes(off, "big")
        n = int.from_bytes(p[i + 3:i + 5], "big")
        i += 5
        if n == 0:
            rn = int.from_bytes(p[i:i + 2], "big")
            d = p[i + 2:i + 3] * rn
            i += 3
        else:
            d = p[i:i + n]
            i += n
        if o + len(d) > len(rom):
            rom.extend(b"\0" * (o + len(d) - len(rom)))  # as GBA DS (patch.c: calloc)
        rom[o:o + len(d)] = d
    return bytes(rom)


# ---------------------------------------------------------------- ROMs

def crc32(b):
    return "%08x" % (zlib.crc32(b) & 0xFFFFFFFF)


def rom_code(b):
    return b[0xAC:0xB0].decode("ascii", "replace")


def read_rom(path):
    if path.lower().endswith(".zip"):
        with zipfile.ZipFile(path) as z:
            names = [n for n in z.namelist() if n.lower().endswith((".gba", ".agb", ".bin"))]
            if not names:
                raise ValueError(f"{path}: no .gba inside")
            return z.read(names[0])
    return open(path, "rb").read()


def find_rom(release):
    """The ROM for a release (dict with code, crc32) in roms/: by CRC32 first, else by code."""
    if not os.path.isdir(ROMS):
        return None, None
    want = release.get("crc32", "").lower()
    by_code = None
    for name in sorted(os.listdir(ROMS)):
        if not name.lower().endswith((".gba", ".zip", ".agb")):
            continue
        p = os.path.join(ROMS, name)
        try:
            b = read_rom(p)
        except Exception:
            continue
        if want and crc32(b) == want:
            return p, b
        if rom_code(b) == release["code"] and by_code is None:
            by_code = (p, b)
    return by_code if by_code else (None, None)


def gba_off(addr):
    """A GBA ROM address (0x08000000-0x09FFFFFF) or a file offset, as a file offset."""
    if 0x08000000 <= addr < 0x0A000000:
        return addr - 0x08000000
    if addr < 0x02000000:
        return addr
    raise ValueError(f"0x{addr:X} is not in the ROM (0x08000000-0x09FFFFFF or a file offset)")


def gba_addr(off):
    return 0x08000000 + off


# ---------------------------------------------------------------- assembly

CLANG = ["clang", "--target=arm-none-eabi", "-mcpu=arm7tdmi", "-c"]


def assemble(src, base, mode="thumb", syms=None, consts=None):
    """Assemble src at GBA address base. syms: {name: address} (odd = Thumb code),
    resolved by the linker (BL gets a veneer if out of +-4 MB range); consts:
    {name: value} as .equ (usable as immediates). Returns the bytes."""
    syms, consts = syms or {}, consts or {}
    head = [".syntax unified", "." + mode, ".section .text", ".global _start", "_start:"]
    eq = [f".equ {k}, {int(v)}" for k, v in consts.items()]
    body = "\n".join(eq + head) + "\n" + src + "\n.pool\n"
    sym_src = [".syntax unified", ".thumb"]
    for k, v in syms.items():
        v = int(v)
        if v & 1:
            sym_src += [f".global {k}", f".thumb_set {k}, 0x{v - 1:X}"]
        else:
            sym_src += [f".global {k}", f".set {k}, 0x{v:X}"]
    with tempfile.TemporaryDirectory() as d:
        open(os.path.join(d, "a.s"), "w").write(body)
        open(os.path.join(d, "s.s"), "w").write("\n".join(sym_src) + "\n")
        for f in ("a", "s"):
            r = subprocess.run(CLANG + [os.path.join(d, f + ".s"), "-o", os.path.join(d, f + ".o")],
                               capture_output=True, text=True)
            if r.returncode:
                raise ValueError("assembler:\n" + r.stderr + "\n--- source ---\n" + body)
        r = subprocess.run(["ld.lld", f"-Ttext=0x{base:X}", "-e", "_start", os.path.join(d, "a.o"),
                            os.path.join(d, "s.o"), "-o", os.path.join(d, "a.elf")], capture_output=True, text=True)
        if r.returncode:
            raise ValueError("linker:\n" + r.stderr)
        subprocess.run(["llvm-objcopy", "-O", "binary", "-j", ".text", os.path.join(d, "a.elf"),
                        os.path.join(d, "a.bin")], check=True)
        return open(os.path.join(d, "a.bin"), "rb").read()


def thumb_bl(at, target):
    """The 4 bytes of a Thumb BL at address at to target (+-4 MB)."""
    d = (target & ~1) - (at + 4)
    if not -0x400000 <= d < 0x400000:
        raise ValueError(f"BL from 0x{at:X} to 0x{target:X} is out of range: use hook() (it veneers)")
    d >>= 1
    hi = 0xF000 | ((d >> 11) & 0x7FF)
    lo = 0xF800 | (d & 0x7FF)
    return struct.pack("<HH", hi, lo)


# ---------------------------------------------------------------- the Patch object

class Patch:
    """What a game's patch.py gets: build(p) writes its fixes through it.

    p.ratio "16:9"; p.num, p.den; p.W, p.H (the picture); p.MX, p.MY (each
    margin: 22/0 for 16:9, 8/0 for 16:10, 0/10 for 4:3); p.wide / p.tall;
    p.release (the game.json entry: code, crc32, ...); p.code; p.rom (bytes).
    """

    def __init__(self, rom, release, ratio, free_space=()):
        self.rom = bytes(rom)
        self.release = release
        self.code = release["code"]
        self.ratio = ratio
        self.num, self.den = parse_ratio(ratio)
        self.W, self.H = picture(self.num, self.den)
        self.MX, self.MY = (self.W - GBA_W) // 2, (self.H - GBA_H) // 2
        self.wide, self.tall = self.MX > 0, self.MY > 0
        self.writes = []  # (off, bytes, note)
        self.free = [[gba_off(int(str(a), 0)), gba_off(int(str(b), 0))] for a, b in free_space]
        self.notes = []

    # reading
    def off(self, addr):
        return gba_off(addr)

    def read(self, addr, n):
        o = gba_off(addr)
        return self.rom[o:o + n]

    def r16(self, addr):
        return struct.unpack("<H", self.read(addr, 2))[0]

    def r32(self, addr):
        return struct.unpack("<I", self.read(addr, 4))[0]

    def find(self, pattern, start=0, end=None):
        """Every GBA address where pattern (bytes, or hex with ?? wildcards) is."""
        if isinstance(pattern, str):
            rx = re.compile(b"".join(b"." if t == "??" else re.escape(bytes.fromhex(t))
                                     for t in pattern.split()), re.S)
        else:
            rx = re.compile(re.escape(pattern), re.S)
        s, e = gba_off(start) if start else 0, gba_off(end) if end else len(self.rom)
        return [gba_addr(m.start()) for m in rx.finditer(self.rom, s, e)]

    def find1(self, pattern, **kw):
        hits = self.find(pattern, **kw)
        if len(hits) != 1:
            raise ValueError(f"expected one match for {pattern!r}, found {len(hits)}")
        return hits[0]

    # writing
    def write(self, addr, data, expect=None, note=""):
        """Write bytes at addr. expect: the bytes that must be there now (bytes or
        hex string), so a wrong dump or a wrong address fails loudly."""
        o = gba_off(addr)
        data = bytes(data)
        if expect is not None:
            exp = bytes.fromhex(expect) if isinstance(expect, str) else bytes(expect)
            have = self.rom[o:o + len(exp)]
            if have != exp:
                raise ValueError(f"0x{gba_addr(o):08X} {note}: expected {exp.hex(' ')}, ROM has {have.hex(' ')}")
        for wo, wd, wn in self.writes:
            a, b = max(o, wo), min(o + len(data), wo + len(wd))
            if a < b and data[a - o:b - o] != wd[a - wo:b - wo]:
                raise ValueError(f"0x{gba_addr(o):08X} ({note}) overlaps an earlier write at 0x{gba_addr(wo):08X} ({wn})")
        self.writes.append((o, data, note))

    def u8(self, addr, v, expect=None, note=""):
        self.write(addr, struct.pack("<B", v & 0xFF), self._exp(expect, "<B"), note)

    def u16(self, addr, v, expect=None, note=""):
        self.write(addr, struct.pack("<H", v & 0xFFFF), self._exp(expect, "<H"), note)

    def u32(self, addr, v, expect=None, note=""):
        self.write(addr, struct.pack("<I", v & 0xFFFFFFFF), self._exp(expect, "<I"), note)

    @staticmethod
    def _exp(e, fmt):
        if e is None or isinstance(e, (bytes, str)):
            return e
        return struct.pack(fmt, e & (0xFF if fmt == "<B" else 0xFFFF if fmt == "<H" else 0xFFFFFFFF))

    def nop(self, addr, n=2, expect=None, note=""):
        """Thumb NOPs (mov r8, r8) over n bytes."""
        self.write(addr, b"\xc0\x46" * (n // 2), expect, note)

    # free space
    def alloc(self, n, align=4):
        for r in self.free:
            a = (r[0] + align - 1) & ~(align - 1)
            if a + n <= r[1]:
                r[0] = a + n
                return gba_addr(a)
        raise ValueError(f"no free space left for {n} bytes (game.json free_space)")

    def _place(self, n, align=4):
        for r in self.free:
            a = (r[0] + align - 1) & ~(align - 1)
            if a + n <= r[1]:
                return gba_addr(a)
        raise ValueError(f"no free space left for {n} bytes (game.json free_space)")

    def data(self, data, align=4, note=""):
        """Put bytes in free space; returns their address."""
        a = self.alloc(len(data), align)
        self.write(a, data, note=note)
        return a

    # code
    def asm(self, src, at=None, mode="thumb", syms=None, consts=None, expect=None, note=""):
        """Assemble src (Thumb by default) at `at`, or in free space if at is None.
        Returns the address (with the Thumb bit set for Thumb code in free space)."""
        if at is None:
            guess = self._place(4)
            size = len(assemble(src, guess, mode, syms, consts))
            for _ in range(3):
                a = self._place(size + 8)
                b = assemble(src, a, mode, syms, consts)
                if len(b) <= size + 8:
                    break
                size = len(b)
            a = self.alloc(len(b))
            self.write(a, b, note=note or "code")
            return a | (1 if mode == "thumb" else 0)
        b = assemble(src, at & ~1, mode, syms, consts)
        self.write(at & ~1, b, expect, note)
        return at

    def thumb(self, src, **kw):
        return self.asm(src, mode="thumb", **kw)

    def arm(self, src, **kw):
        return self.asm(src, mode="arm", **kw)

    def bl(self, at, target, expect=None, note=""):
        self.write(at, thumb_bl(at & ~1, target), expect, note)

    def hook(self, at, src, expect, length=4, syms=None, consts=None, note=""):
        """Replace `length` bytes of Thumb code at `at` with a BL into src (put in
        free space). src runs with lr = the return address: it must do the work
        of the instructions it replaced (unless they're PC-relative, copy them
        as they were) and end with `bx lr` (push {lr} first if it calls
        anything). Bytes after the BL in `length` become NOPs."""
        if length < 4 or length % 2:
            raise ValueError("a hook replaces 4 or more bytes, an even number")
        exp = bytes.fromhex(expect) if isinstance(expect, str) else bytes(expect)
        if len(exp) != length:
            raise ValueError(f"hook at 0x{at:X}: expect must be the {length} bytes replaced")
        target = self.thumb(src, syms=syms, consts=consts, note=f"hook for 0x{at:08X} {note}")
        d = (target & ~1) - ((at & ~1) + 4)
        if not -0x400000 <= d < 0x400000:
            # out of range: a veneer in range is not guaranteed; jump through a register-free long call
            raise ValueError(f"hook at 0x{at:X}: free space 0x{target:X} is out of BL range; add free space within 4 MB")
        self.write(at & ~1, thumb_bl(at & ~1, target) + b"\xc0\x46" * ((length - 4) // 2), exp, note)
        return target

    def note(self, text):
        """A line for the build report (what this ratio's patch changes, in words)."""
        self.notes.append(text)

    # result
    def ranges(self):
        return [(o, o + len(d)) for o, d, _ in self.writes]

    def apply(self):
        rom = bytearray(self.rom)
        for o, d, _ in self.writes:
            if o + len(d) > len(rom):
                rom.extend(b"\0" * (o + len(d) - len(rom)))  # as GBA DS (patch.c: calloc)
            rom[o:o + len(d)] = d
        return bytes(rom)


# ---------------------------------------------------------------- games

def game_dir(slug):
    d = os.path.join(GAMES, slug)
    if not os.path.isdir(d):
        raise SystemExit(f"no game games/{slug}/ (tools/wsp.py new {slug} ...)")
    return d


def load_game(slug, root=None):
    d = os.path.join(root, slug) if root else game_dir(slug)
    g = json.load(open(os.path.join(d, "game.json")))
    g["slug"] = slug
    g["dir"] = d
    spec = importlib.util.spec_from_file_location(f"game_{slug.replace('-', '_')}", os.path.join(d, "patch.py"))
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    g["module"] = mod
    return g


def marker_offset(g, release, rom, used):
    m = release.get("marker", g.get("marker", "auto"))
    if m != "auto":
        o = gba_off(int(str(m), 0))
        if o % 16:
            raise ValueError("the marker goes on a 16-byte boundary")
        return o
    # auto: the last 32 bytes of 0xFF (or 0x00) padding on a 16-byte boundary below 16 MB, not used by a fix
    end = min(len(rom), IPS_LIMIT) - 32
    o = end - end % 16
    while o >= 0x200:
        b = rom[o:o + 32]
        if (b == b"\xff" * 32 or b == b"\x00" * 32) and rom[o + 32:o + 64] in (b"\xff" * 32, b"\x00" * 32, b"") \
                and not any(a < o + 32 and o < z for a, z in used):
            return o
        o -= 16
    raise ValueError("no padding for the marker: set \"marker\" in game.json")


def patch_name(g, release, ratio):
    base = release.get("patch_name") or g["title"]
    return f"{base} ({ratio_dash(ratio)}).ips"


def build_one(g, release, ratio, rom):
    """(ips bytes, Patch, marker offset) for one release and ratio."""
    p = Patch(rom, release, ratio, release.get("free_space", g.get("free_space", [])))
    g["module"].build(p)
    off = marker_offset(g, release, rom, p.ranges())
    p.write(off, marker(p.num, p.den), note="GBA DS widescreen marker")
    new = p.apply()
    return ips_from_ranges(new, p.ranges()), p, off


INDEX_HEAD = ("# Gee Bee Ayy widescreen patches for GBA DS: made by tools/wsp.py index, don't edit.\n"
              "# Same format as kyannon/gba-ds widescreen/index.txt (GBADS_WIDE_URL can point here).\n"
              "# code<TAB>ratio<TAB>file under patches/<TAB>SHA-256<TAB>the ROM files it fits (CRC32s, or -)\n")


def index_text(folder=PATCHES):
    lines = []
    if os.path.isdir(folder):
        for code in sorted(os.listdir(folder)):
            d = os.path.join(folder, code)
            if not os.path.isdir(d):
                continue
            if len(code) != 4:
                raise ValueError(f"patches/{code}: folders are named by the game's 4-letter code")
            crcs = []
            dumps = os.path.join(d, "dumps.txt")
            if os.path.exists(dumps):
                for line in open(dumps):
                    line = line.split("#")[0].strip()
                    if line:
                        crcs.append("%08x" % int(line, 16))
            for name in sorted(os.listdir(d)):
                if os.path.splitext(name)[1].lower() not in (".ips", ".bps"):
                    continue
                if "\t" in name or "\n" in name:
                    raise ValueError(f"{name}: no tabs or line breaks in a name")
                data = open(os.path.join(d, name), "rb").read()
                m = find_marker(data)
                if not m:
                    raise ValueError(f"patches/{code}/{name}: no widescreen marker in it")
                lines.append("\t".join([code, f"{m[1]}:{m[2]}", f"{code}/{name}",
                                        hashlib.sha256(data).hexdigest(), ",".join(crcs) or "-"]))
    return INDEX_HEAD + "".join(l + "\n" for l in lines)


# ---------------------------------------------------------------- GBA DS (host build)

def gbads_dir():
    d = os.environ.get("GBADS_DIR") or os.path.join(os.path.dirname(ROOT), "gba-ds")
    return os.path.abspath(d)


def gbads_bin(name):
    p = os.path.join(gbads_dir(), "build", "host", name)
    if not os.path.exists(p):
        raise SystemExit(f"{p} not found: clone kyannon/gba-ds beside this repo (or set GBADS_DIR), "
                         "then scripts/setup-host.sh and make tools there")
    return p


def which(x):
    return shutil.which(x)
