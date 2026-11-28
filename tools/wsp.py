#!/usr/bin/env python3
"""wsp: build, check and test Gee Bee Ayy's widescreen patches for GBA DS.

    wsp.py new SLUG --code AXXE --title "Game Title" [--crc CRC32]
                                    a game folder from games/_template
    wsp.py build [SLUG...] [--ratio R] [--release CODE]
                                    patches/CODE/<Title> (16-9).ips etc., dumps.txt,
                                    index.txt and a report per patch in build/
    wsp.py apply SLUG --ratio R [--release CODE] [-o OUT.gba]
                                    the patched ROM (for the web player, any emulator)
    wsp.py check [SLUG...]          every committed patch rebuilt and compared (when
                                    its ROM is in roms/), markers, index.txt
    wsp.py index [--check]          patches/index.txt
    wsp.py state SLUG NAME --ratio R [--from STATE] [--script FILE] [--sav FILE]
                                    a save state made by GBA DS's harness on the
                                    patched ROM: games/SLUG/states/<ratio>/NAME.ss
                                    (and its wide preview, NAME.png)
    wsp.py shots SLUG --ratio R [--raw] [--frames N] [STATE...]
                                    GBA DS (headless) shows each state with the patch
                                    on: build/shots/SLUG/<ratio>/*.png and sheet.png;
                                    --raw: the unpatched game forced wide (what the
                                    game has past its edges before any fix)
    wsp.py selftest                 the whole chain on GBA DS's own test ROM

ROMs are never committed: put them in roms/ (any name, .gba or .zip). GBA DS is
expected beside this repository (../gba-ds, or GBADS_DIR) with its host build
(scripts/setup-host.sh; make tools).
"""
import argparse
import glob
import json
import os
import shutil
import subprocess
import sys
import tempfile

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import wslib as W  # noqa: E402


def releases_of(g, code=None):
    rs = g["releases"]
    if code:
        rs = [r for r in rs if r["code"] == code]
        if not rs:
            raise SystemExit(f"{g['slug']}: no release {code} in game.json")
    return rs


def need_rom(g, rel):
    path, rom = W.find_rom(rel)
    if rom is None:
        raise SystemExit(f"{g['slug']}: no ROM for {rel['code']} in roms/ (CRC32 {rel.get('crc32', '?')}); attach it")
    c = W.crc32(rom)
    if rel.get("crc32") and c != rel["crc32"].lower():
        print(f"warning: {os.path.basename(path)} is CRC32 {c}, game.json's {rel['code']} dump is {rel['crc32']}", file=sys.stderr)
    return path, rom


def ratios_of(g, ratio):
    if ratio:
        W.parse_ratio(ratio)
        return [ratio]
    return [r for r in W.RATIOS if r in g.get("ratios", {})]


def states_dir(g, rel, ratio):
    sub = "base" if ratio in (None, "base") else W.ratio_dash(ratio)
    if rel is not g["releases"][0]:
        sub = rel["code"] + "-" + sub
    return os.path.join(g["dir"], "states", sub)


def all_slugs():
    return sorted(d for d in os.listdir(W.GAMES) if not d.startswith("_") and os.path.isdir(os.path.join(W.GAMES, d)))


# ---------------------------------------------------------------- commands

def cmd_new(a):
    d = os.path.join(W.GAMES, a.slug)
    if os.path.exists(d):
        raise SystemExit(f"games/{a.slug} exists")
    shutil.copytree(os.path.join(W.GAMES, "_template"), d)
    gj = os.path.join(d, "game.json")
    g = json.load(open(gj))
    g["title"] = a.title
    g["releases"][0]["code"] = a.code
    g["releases"][0]["crc32"] = (a.crc or "").lower()
    json.dump(g, open(gj, "w"), indent=2)
    open(gj, "a").write("\n")
    for f in ("README.md", "patch.py"):
        fp = os.path.join(d, f)
        text = open(fp).read()  # read before opening for writing (which truncates)
        open(fp, "w").write(text.replace("GAME TITLE", a.title).replace('"CODE"', f'"{a.code}"')
                            .replace("CODE", a.code).replace("SLUG", a.slug))
    print(f"games/{a.slug}/ made: fill in game.json (dumps, free space), README.md, patch.py")


def build_game(g, ratio=None, code=None, write=True, quiet=False):
    out = []
    if not ratios_of(g, ratio):
        print(f"{g['slug']}: no ratio started yet (game.json \"ratios\")")
    for rel in releases_of(g, code):
        _, rom = need_rom(g, rel)
        for r in ratios_of(g, ratio):
            ips, p, moff = W.build_one(g, rel, r, rom)
            name = W.patch_name(g, rel, r)
            folder = os.path.join(W.PATCHES, rel["code"])
            # check: it applies, the marker is found where it was put
            new = W.ips_apply(rom, ips)
            m = W.find_marker(new)
            assert m and m[0] == moff and (m[1], m[2]) == (p.num, p.den), "marker check failed"
            rep_dir = os.path.join(W.BUILD, g["slug"])
            os.makedirs(rep_dir, exist_ok=True)
            rep = [f"{name}: {rel['code']} {r}, {p.W} x {p.H} (margins {p.MX} x {p.MY})",
                   f"ROM CRC32 {W.crc32(rom)} -> {W.crc32(new)}; IPS {len(ips)} bytes; marker at 0x{moff:X}", ""]
            rep += [f"- {t}" for t in p.notes]
            rep += [""] + [f"0x{W.gba_addr(o):08X} {len(d):5d}  {n}" for o, d, n in sorted(p.writes)]
            open(os.path.join(rep_dir, f"{rel['code']}-{W.ratio_dash(r)}.txt"), "w").write("\n".join(rep) + "\n")
            if write:
                os.makedirs(folder, exist_ok=True)
                open(os.path.join(folder, name), "wb").write(ips)
                crcs = [x["crc32"].lower() for x in g["releases"] if x["code"] == rel["code"] and x.get("crc32")]
                if crcs:
                    open(os.path.join(folder, "dumps.txt"), "w").write("".join(c + "\n" for c in crcs))
            out.append((rel, r, name, ips, p))
            if not quiet:
                print(f"{rel['code']} {r:5}  {name}  ({len(p.writes) - 1} fixes, {len(ips)} bytes)")
    return out


def cmd_build(a):
    for slug in a.slugs or all_slugs():
        build_game(W.load_game(slug), a.ratio, a.release)
    write_index()


def write_index():
    os.makedirs(W.PATCHES, exist_ok=True)
    open(os.path.join(W.PATCHES, "index.txt"), "w").write(W.index_text())
    print("patches/index.txt updated")


def cmd_index(a):
    text = W.index_text()
    path = os.path.join(W.PATCHES, "index.txt")
    old = open(path).read() if os.path.exists(path) else ""
    if a.check:
        if old != text:
            raise SystemExit("patches/index.txt is out of date: run tools/wsp.py index")
        print("patches/index.txt is up to date")
    else:
        write_index()


def cmd_check(a):
    bad = 0
    for slug in a.slugs or all_slugs():
        g = W.load_game(slug)
        for rel in g["releases"]:
            path, rom = W.find_rom(rel)
            for r in ratios_of(g, None):
                f = os.path.join(W.PATCHES, rel["code"], W.patch_name(g, rel, r))
                if not os.path.exists(f):
                    print(f"{slug}: {rel['code']} {r}: not built yet")
                    continue
                if rom is None:
                    print(f"{slug}: {rel['code']} {r}: no ROM in roms/, only the marker checked")
                    if not W.find_marker(open(f, "rb").read()):
                        print("  NO MARKER"); bad = 1
                    continue
                (_, _, _, ips, _), = build_game(g, r, rel["code"], write=False, quiet=True)
                if ips != open(f, "rb").read():
                    print(f"{slug}: {rel['code']} {r}: the committed patch differs from patch.py's: run build"); bad = 1
                else:
                    print(f"{slug}: {rel['code']} {r}: ok")
    try:
        cmd_index(argparse.Namespace(check=True))
    except SystemExit as e:
        print(e); bad = 1
    sys.exit(bad)


def patched_rom(g, rel, ratio):
    _, rom = need_rom(g, rel)
    if ratio in (None, "base"):
        return rom, None
    (_, _, name, ips, _), = build_game(g, ratio, rel["code"], write=False, quiet=True)
    return W.ips_apply(rom, ips), ips


def cmd_apply(a):
    g = W.load_game(a.slug)
    rel = releases_of(g, a.release)[0]
    rom, _ = patched_rom(g, rel, a.ratio)
    out = a.out or os.path.join(W.BUILD, g["slug"], W.patch_name(g, rel, a.ratio)[:-4] + ".gba")
    os.makedirs(os.path.dirname(os.path.abspath(out)), exist_ok=True)
    open(out, "wb").write(rom)
    print(f"{out}: CRC32 {W.crc32(rom)}")


def cmd_state(a):
    g = W.load_game(a.slug)
    rel = releases_of(g, a.release)[0]
    rom, _ = patched_rom(g, rel, a.ratio)
    sd = states_dir(g, rel, a.ratio)
    os.makedirs(sd, exist_ok=True)
    script = a.script or os.path.join(g["dir"], "states", "scripts", a.name + ".txt")
    lines = []
    if a.frm:
        lines.append("load " + os.path.abspath(a.frm))
    if os.path.exists(script):
        lines += [l for l in open(script).read().splitlines() if l.strip() and not l.startswith("#")]
    elif a.script:
        raise SystemExit(f"{script}: not found")
    if not lines:
        raise SystemExit(f"nothing to run: write {os.path.relpath(script, W.ROOT)} (harness commands) or give --from")
    with tempfile.TemporaryDirectory() as d:
        rp = os.path.join(d, rel["code"] + ".gba")
        open(rp, "wb").write(rom)
        lines += [f"save {os.path.join(sd, a.name + '.ss')}", "shot gba"]
        open(os.path.join(d, "h.txt"), "w").write("\n".join(lines) + "\n")
        env = dict(os.environ)
        if a.sav:
            env["HARNESS_SAVE"] = os.path.abspath(a.sav)
        r = subprocess.run([W.gbads_bin("harness"), rp, d, os.path.join(d, "h.txt")], env=env,
                           capture_output=True, text=True)
        if r.returncode:
            raise SystemExit("harness failed:\n" + r.stdout + r.stderr)
    print(f"{os.path.relpath(os.path.join(sd, a.name + '.ss'), W.ROOT)} saved")
    if a.ratio not in (None, "base"):
        shots = render(g, rel, a.ratio, [os.path.join(sd, a.name + ".ss")])
        shutil.copy(shots[0], os.path.join(sd, a.name + ".png"))
        print(f"preview: {os.path.relpath(os.path.join(sd, a.name + '.png'), W.ROOT)}")


def render(g, rel, ratio, states, raw=False, frames=30):
    """GBA DS, headless, showing each state with this ratio's patch on; native-size PNGs."""
    from PIL import Image
    num, den = W.parse_ratio(ratio)
    pw, ph = W.picture(num, den)
    _, base = need_rom(g, rel)
    outdir = os.path.join(W.BUILD, "shots", g["slug"], ("raw-" if raw else "") + W.ratio_dash(ratio))
    os.makedirs(outdir, exist_ok=True)
    made = []
    with tempfile.TemporaryDirectory() as d:
        rp = os.path.join(d, "game.gba")
        open(rp, "wb").write(base)
        env = dict(os.environ, SDL_VIDEODRIVER="offscreen", SDL_AUDIODRIVER="dummy", SDL_RENDER_DRIVER="software",
                   GBADS_WINDOW="1024x1536", GBADS_SYNC="1", GBADS_LANG_ASK="0")
        if raw:
            env["GBADS_WIDE"] = ratio
        else:
            (_, _, _, ips, _), = build_game(g, ratio, rel["code"], write=False, quiet=True)
            open(os.path.join(d, "game.ips"), "wb").write(ips)  # beside the ROM: GBA DS applies it
        for st in states:
            name = os.path.splitext(os.path.basename(st))[0]
            bmp = os.path.join(d, name + ".bmp")
            open(os.path.join(d, "in.txt"), "w").write(f"{frames} SHOT:{bmp}\n{frames + 1} QUIT\n")
            sdir = os.path.join(d, "st")
            shutil.rmtree(sdir, ignore_errors=True)
            os.makedirs(sdir)
            r = subprocess.run([W.gbads_bin("gba-ds"), f"--state-dir={sdir}", "--quick_bar_hint=0", "--overlays=off",
                                "--scale=integer", "--update_check=0", f"--load-state={os.path.abspath(st)}",
                                f"--input-script={os.path.join(d, 'in.txt')}", rp],
                               env=env, capture_output=True, text=True, timeout=300)
            log = r.stdout + r.stderr
            want = f"widescreen: {num}:{den}, {pw} x {ph}"
            if want not in log:
                raise SystemExit(f"GBA DS didn't show {ratio} for {name}:\n" + "\n".join(
                    l for l in log.splitlines() if "wide" in l or "patch" in l or "load state" in l))
            if not os.path.exists(bmp):
                raise SystemExit(f"no screenshot for {name}:\n{log[-2000:]}")
            im = Image.open(bmp).convert("RGB").crop((0, 0, 1024, 768))
            s = min(1024 // pw, 768 // ph)
            x0, y0 = (1024 - pw * s) // 2, (768 - ph * s) // 2
            im = im.crop((x0, y0, x0 + pw * s, y0 + ph * s)).resize((pw, ph), Image.NEAREST)
            out = os.path.join(outdir, name + ".png")
            im.save(out)
            made.append(out)
    if len(made) > 1 or made:
        sheet(made, os.path.join(outdir, "sheet.png"), pw, ph)
    return made


def sheet(pngs, out, pw, ph, scale=2, cols=3):
    from PIL import Image, ImageDraw
    rows = (len(pngs) + cols - 1) // cols
    c = min(cols, len(pngs))
    S = Image.new("RGB", (c * (pw * scale + 8) + 8, rows * (ph * scale + 24) + 8), (40, 40, 40))
    dr = ImageDraw.Draw(S)
    for i, p in enumerate(pngs):
        x, y = 8 + (i % cols) * (pw * scale + 8), 8 + (i // cols) * (ph * scale + 24)
        S.paste(Image.open(p).resize((pw * scale, ph * scale), Image.NEAREST), (x, y + 16))
        dr.text((x, y + 2), os.path.basename(p)[:-4], fill=(230, 230, 230))
    S.save(out)


def cmd_shots(a):
    g = W.load_game(a.slug)
    rel = releases_of(g, a.release)[0]
    states = a.states or sorted(glob.glob(os.path.join(states_dir(g, rel, a.ratio), "*.ss"))) \
        or sorted(glob.glob(os.path.join(states_dir(g, rel, "base"), "*.ss")))
    if not states:
        raise SystemExit("no states: make some with wsp.py state, or name them")
    made = render(g, rel, a.ratio, states, a.raw, a.frames)
    print("\n".join(os.path.relpath(m, W.ROOT) for m in made))
    print(os.path.relpath(os.path.join(os.path.dirname(made[0]), "sheet.png"), W.ROOT))


def cmd_selftest(a):
    """The chain on GBA DS's own test ROM (tools/widetest), in build/selftest."""
    gd = W.gbads_dir()
    root = os.path.join(W.BUILD, "selftest")
    shutil.rmtree(root, ignore_errors=True)
    os.makedirs(root)
    subprocess.run([sys.executable, os.path.join(gd, "tools", "widetest", "build.py"), os.path.join(root, "wt")],
                   check=True, capture_output=True)
    rom = open(os.path.join(root, "wt", "GBA DS Widescreen Test.gba"), "rb").read()
    games = os.path.join(root, "games")
    shutil.copytree(os.path.join(W.GAMES, "_template"), os.path.join(games, "selftest"))
    g = json.load(open(os.path.join(games, "selftest", "game.json")))
    g["title"] = "Selftest"
    g["releases"][0].update(code="ZWSE", crc32=W.crc32(rom))
    g["marker"] = "0x200"  # the test ROM reads its marker there
    g["ratios"] = {r: "selftest" for r in W.RATIOS}
    json.dump(g, open(os.path.join(games, "selftest", "game.json"), "w"))
    # a demo fix: an assembled routine in free space (never called), to exercise asm + alloc
    open(os.path.join(games, "selftest", "patch.py"), "w").write(
        "def build(p):\n"
        "    a = p.thumb('movs r0, #MX\\n bx lr', consts={'MX': p.MX}, note='demo routine')\n"
        "    p.note(f'demo routine at 0x{a:08X}, margins {p.MX}x{p.MY}')\n")
    g["free_space"] = [["0x08002800", "0x08002C00"]]
    g["releases"][0]["free_space"] = g["free_space"]
    json.dump(g, open(os.path.join(games, "selftest", "game.json"), "w"))
    saved = (W.GAMES, W.PATCHES, W.ROMS)
    W.GAMES, W.PATCHES, W.ROMS = games, os.path.join(root, "patches"), os.path.join(root, "roms")
    try:
        os.makedirs(W.ROMS)
        open(os.path.join(W.ROMS, "zwse.gba"), "wb").write(rom)
        gg = W.load_game("selftest")
        built = build_game(gg)
        write_index()
        assert W.index_text() == open(os.path.join(W.PATCHES, "index.txt")).read()
        os.makedirs(os.path.join(gg["dir"], "states", "scripts"), exist_ok=True)
        open(os.path.join(gg["dir"], "states", "scripts", "scene2.txt"), "w").write("wait 90\nhold A 2\nwait 30\n")
        for r in W.RATIOS:
            cmd_state(argparse.Namespace(slug="selftest", name="scene2", ratio=r, release=None, frm=None, script=None, sav=None))
        raw = render(gg, gg["releases"][0], "16:9", [os.path.join(gg["dir"], "states", "16-9", "scene2.ss")], raw=True)
        from PIL import Image
        for r in W.RATIOS:
            im = Image.open(os.path.join(gg["dir"], "states", W.ratio_dash(r), "scene2.png"))
            assert im.size == W.picture(*W.parse_ratio(r)), (r, im.size)
        print(f"selftest ok: {len(built)} patches built, applied by GBA DS, states and previews in {os.path.relpath(gg['dir'], W.ROOT)}/states, raw shot {os.path.relpath(raw[0], W.ROOT)}")
    finally:
        W.GAMES, W.PATCHES, W.ROMS = saved


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    sub = ap.add_subparsers(dest="cmd", required=True)
    p = sub.add_parser("new"); p.add_argument("slug"); p.add_argument("--code", required=True)
    p.add_argument("--title", required=True); p.add_argument("--crc")
    p = sub.add_parser("build"); p.add_argument("slugs", nargs="*"); p.add_argument("--ratio"); p.add_argument("--release")
    p = sub.add_parser("apply"); p.add_argument("slug"); p.add_argument("--ratio", required=True)
    p.add_argument("--release"); p.add_argument("-o", "--out")
    p = sub.add_parser("check"); p.add_argument("slugs", nargs="*")
    p = sub.add_parser("index"); p.add_argument("--check", action="store_true")
    p = sub.add_parser("state"); p.add_argument("slug"); p.add_argument("name")
    p.add_argument("--ratio", required=True, help="16:9, 16:10, 4:3, or base (unpatched)")
    p.add_argument("--from", dest="frm"); p.add_argument("--script"); p.add_argument("--sav"); p.add_argument("--release")
    p = sub.add_parser("shots"); p.add_argument("slug"); p.add_argument("states", nargs="*")
    p.add_argument("--ratio", required=True); p.add_argument("--raw", action="store_true")
    p.add_argument("--frames", type=int, default=30); p.add_argument("--release")
    sub.add_parser("selftest")
    a = ap.parse_args()
    {"new": cmd_new, "build": cmd_build, "apply": cmd_apply, "check": cmd_check, "index": cmd_index,
     "state": cmd_state, "shots": cmd_shots, "selftest": cmd_selftest}[a.cmd](a)


if __name__ == "__main__":
    main()
