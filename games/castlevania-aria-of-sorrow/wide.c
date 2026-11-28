/* Castlevania: Aria of Sorrow (A2CE): wide background maps and camera (rules W-1, W-2).
 *
 * Source for wide.s, which patch.py assembles into free space. Rebuild wide.s after
 * changing this file:  python3 games/castlevania-aria-of-sorrow/mkasm.py
 * (clang --target=arm-none-eabi -mcpu=arm7tdmi -mthumb -O2 -S). wide.s is committed so the
 * patch's bytes depend only on the assembler, not on the C compiler.
 *
 * The game keeps BG1-3 (the room's layers) as 32x32-tile maps in screenblocks 29-31 and
 * streams one column / row as the camera moves. A 284-px picture would show the same
 * columns twice. Here, when a layer is in its room setup (charbase 2, screenblock 28+n,
 * 256x256, text mode), it gets a 64x32 map in screenblocks 2-3 / 4-5 / 6-7 (unused during
 * play; not 0-1: BG0's blank tile 0 is there), and columns and rows are streamed MX (and MY) + 8 px beyond the GBA's edges.
 * The main camera (BG1) is kept MX px inside the room's edges, so the picture's edge,
 * not the GBA's, stops at the room's edge; rooms narrower than the picture are centred.
 *
 * Names follow the cvaos decompilation (github.com/testyourmine/cvaos).
 */
typedef unsigned char u8;
typedef unsigned short u16;
typedef unsigned int u32;
typedef signed int s32;

/* margins, from patch.py (absolute symbols: their address is the value) */
extern char WS_MX[], WS_MY[];
#define MX ((s32) WS_MX)
#define MY ((s32) WS_MY)

struct BgMeta {          /* EwramData_unkA078_0 */
	u8 w, h;             /* in 256-px screens */
	u16 flags;
};
struct BgInfo {          /* EwramData_unkA078, gEwramData->bgInfo[4] */
	struct BgMeta* meta;
	s32 x, y;            /* 16.16 */
	s32 xVel, yVel;
	u16 unk_14, unk_16;
	u8 type, pad[3];
};

#define BGINFO(bg) ((struct BgInfo*) (0x02000000 + 0xA078) + (bg))  /* gEwramData (a ROM constant) */
#define SHADOW_BGCNT ((volatile u16*) 0x03002C60)  /* gDisplayRegisters.bgCnt[4] */
#define SHADOW_BGOFS ((volatile u16*) 0x03002C68)  /* gDisplayRegisters.bgOfs[4] (h, v) */
#define SHADOW_DISPCNT (*(volatile u16*) 0x03002CB0)
#define HW_BGCNT ((volatile u16*) 0x04000008)
#define ROOMMETA ((struct BgMeta* volatile*) 0x0203FE10) /* [bg]: the room map drawn wide on room entry */
#define SHOWN ((volatile u8*) 0x0203FE0C)       /* [bg]: the wide map was shown last frame */

/* the game's functions (absolute symbols, Thumb) */
extern u32 TileAt(struct BgMeta* m, u16 col, u16 row);                 /* sub_08001994 */
extern u16* BgCmdBuffer_WriteData(u8 cmd, u8 len, u16* src, u32 vram);  /* 0x08001580 */
extern void ScrollRight(s32 bg, struct BgInfo* b, s32 v);              /* sub_0803F3F8 */
extern void ScrollLeft(s32 bg, struct BgInfo* b, s32 v);               /* sub_0803F4C8 */
extern void ScrollDown(s32 bg, struct BgInfo* b, s32 v);               /* sub_0803F580 */
extern void ScrollUp(s32 bg, struct BgInfo* b, s32 v);                 /* sub_0803F650 */
extern void ScrollDown0(s32 bg, struct BgInfo* b, s32 v);              /* sub_0803FA10 */
extern void ScrollUp0(s32 bg, struct BgInfo* b, s32 v);                /* sub_0803FAE0 */

/* the room setup a layer has during play */
static int room_layer(int bg) {
	if (bg < 1 || bg > 3) return 0;
	/* in play only (game mode 4): the title's eclipse and the opening scenes set layers up
	 * the same way, with other graphics in the VRAM the wide maps use */
	if (*(volatile u8*) 0x02000010 != 4) return 0;
	u16 c = SHADOW_BGCNT[bg];
	int mode = SHADOW_DISPCNT & 7;
	if (mode > 1 || (mode == 1 && bg >= 2)) return 0;   /* affine there */
	return (c & 0xDF0C) == (((28 + bg) << 8) | 0x08);   /* size 0, sb 28+bg, charbase 2 */
}

/* a room layer showing the map that was set up wide (menus draw their own maps through the
 * same layers, then restore the room's) */
static int wide(int bg) {
	return room_layer(bg) && BGINFO(bg)->meta == ROOMMETA[bg] && ROOMMETA[bg];
}

static u32 wide_addr(int bg, s32 col, s32 row) {
	return 0x06001000 + (u32) (bg - 1) * 0x1000 + ((u32) (col >> 5) & 1) * 0x800
		+ ((u32) col & 31) * 2 + ((u32) row & 31) * 64;
}

/* a tile of the layer; past its edges the layer repeats, as the game's own 32x32 maps do
 * (rooms are walled at their edges, so a one-screen room's margins show its walls) */
static u16 tile(int bg, struct BgMeta* m, s32 col, s32 row) {
	s32 w = m->w * 32, h = m->h * 32;
	if (w <= 0 || h <= 0) return 0;
	/* (loops, not %: no divide on the GBA; the asm keeps clang from making one) */
	while (col < 0) { col += w; __asm__("" : "+r"(col)); }
	while (col >= w) { col -= w; __asm__("" : "+r"(col)); }
	while (row < 0) { row += h; __asm__("" : "+r"(row)); }
	while (row >= h) { row -= h; __asm__("" : "+r"(row)); }
	u16 t = (u16) TileAt(m, (u16) col, (u16) row);
	/* one-screen rooms leave their columns 30-31 (never on the GBA's screen) empty: there the
	 * room's last two columns carry on (W-1) */
	if (m->w == 1 && col >= 30 && (t & 0x3FF) == 0) t = (u16) TileAt(m, (u16) (col - 2), (u16) row);
	return t;
}

static void put_col(int bg, struct BgInfo* b, s32 col) {
	u16 buf[32];
	s32 yi = b->y >> 16;
	s32 r0 = (yi - MY - 8) >> 3, r1 = (yi + 160 + MY + 8) >> 3;
	int n = 0;
	for (s32 r = r0; r <= r1 && n < 32; ++r) buf[n++] = tile(bg, b->meta, col, r);
	BgCmdBuffer_WriteData(0x80, n, buf, wide_addr(bg, col, r0));
}

static void put_row(int bg, struct BgInfo* b, s32 row) {
	u16 buf[32];
	s32 xi = b->x >> 16;
	s32 c = (xi - MX - 8) >> 3, c1 = (xi + 240 + MX + 8) >> 3;
	while (c <= c1) {
		int n = 32 - (c & 31);           /* to the end of this screenblock's row */
		if (n > c1 - c + 1) n = c1 - c + 1;
		for (int i = 0; i < n; ++i) buf[i] = tile(bg, b->meta, c + i, row);
		BgCmdBuffer_WriteData(0, n, buf, wide_addr(bg, c, row));
		c += n;
	}
}

#define STEP (8 << 16)

/* sub_0803FBBC (vfixed = 0) and sub_0803FC6C (vfixed = 1): move layer bg by (dx, dy). */
static void scroll(s32 bg, s32 dx, s32 dy, int v0) {
	struct BgInfo* b = BGINFO(bg);
	struct BgMeta* m = b->meta;
	if (!wide(bg)) {     /* as the game */
		if (m->w > 1) {
			if (dx > 0) ScrollRight(bg, b, dx);
			else if (dx < 0) ScrollLeft(bg, b, dx);
			else b->xVel = 0;
		} else {
			b->xVel = 0;
			b->x = 0;
		}
		if (m->h > 1) {
			if (dy > 0) {
				if (v0) ScrollDown0(bg, b, dy);
				else ScrollDown(bg, b, dy);
			} else if (dy < 0) {
				if (v0) ScrollUp0(bg, b, dy);
				else ScrollUp(bg, b, dy);
			} else {
				b->yVel = 0;
			}
		} else {
			b->yVel = 0;
			b->y = v0 ? 0 : (48 << 16);
		}
	} else {
		int main = bg == 1;
		s32 W = m->w * 256, H = m->h * 256;
		/* horizontal */
		s32 lo = 0, hi = (W - 240) << 16;
		if (main) {
			lo = MX << 16;
			hi -= MX << 16;
		}
		if (m->w <= 1) {
			lo = hi = 0;                     /* one screen wide: where the game keeps it (the
			                                  * game's door and exit checks assume x 0) */
		} else if (hi < lo) {
			lo = hi = ((W - 240) >> 1) << 16;
		}
		s32 x0 = b->x, v = 0;
		if (dx != 0 || (main && (x0 < lo || x0 > hi)) || m->w <= 1) {
			s32 t = x0 + dx;
			if (t < lo) t = lo;
			if (t > hi) t = hi;
			v = t - x0;
			if (v > STEP) v = STEP;
			if (v < -STEP) v = -STEP;
		}
		b->xVel = (m->w <= 1) ? 0 : v;
		if (v != 0) {
			s32 a = x0 >> 16, n = (x0 + v) >> 16;
			b->x = x0 + v;
			if (v > 0) {
				s32 e = 240 + MX + 8;
				if (((a + e) >> 3) != ((n + e) >> 3)) put_col(bg, b, (n + e) >> 3);
			} else {
				s32 e = MX + 8;
				if (((a - e) >> 3) != ((n - e) >> 3)) put_col(bg, b, (n - e) >> 3);
			}
		}
		/* vertical */
		s32 top = v0 ? 0 : 48;
		lo = top << 16;
		hi = (H - 160 - top) << 16;
		if (main) {
			lo += MY << 16;
			hi -= MY << 16;
		}
		if (m->h <= 1 || hi < lo) lo = hi = (m->h <= 1) ? (top << 16) : ((H - 160) >> 1) << 16;
		s32 y0 = b->y;
		v = 0;
		if (dy != 0 || (main && (y0 < lo || y0 > hi)) || m->h <= 1) {
			s32 t = y0 + dy;
			if (t < lo) t = lo;
			if (t > hi) t = hi;
			v = t - y0;
			if (v > STEP) v = STEP;
			if (v < -STEP) v = -STEP;
		}
		b->yVel = (m->h <= 1) ? 0 : v;
		if (v != 0) {
			s32 a = y0 >> 16, n = (y0 + v) >> 16;
			b->y = y0 + v;
			if (v > 0) {
				s32 e = 160 + MY + 8;
				if (((a + e) >> 3) != ((n + e) >> 3)) put_row(bg, b, (n + e) >> 3);
			} else {
				s32 e = MY + 8;
				if (((a - e) >> 3) != ((n - e) >> 3)) put_row(bg, b, (n - e) >> 3);
			}
		}
	}
	SHADOW_BGOFS[bg * 2] = (u16) (b->x >> 16);
	SHADOW_BGOFS[bg * 2 + 1] = (u16) (b->y >> 16);
}

void ws_scroll(s32 bg, s32 dx, s32 dy) { scroll(bg, dx, dy, 0); }
void ws_scroll0(s32 bg, s32 dx, s32 dy) { scroll(bg, dx, dy, 1); }

/* a wide layer's whole 64x32 map at its position */
static void draw_wide(int bg) {
	struct BgInfo* b = BGINFO(bg);
	struct BgMeta* m = b->meta;
	s32 xi = (u16) (b->x >> 16), yi = (u16) (b->y >> 16);
	if (bg == 1) {   /* BG0 (the HUD) shows screenblock 29 as its right half: keep it blank */
		volatile u32* z = (volatile u32*) 0x0600E800;
		for (int i = 0; i < 0x800 / 4; ++i) z[i] = 0;
	}
	s32 c0 = (xi >> 3) - 16, r0 = (yi >> 3) - 4;
	for (s32 r = r0; r < r0 + 32; ++r)
		for (s32 c = c0; c < c0 + 64; ++c) *(volatile u16*) wide_addr(bg, c, r) = tile(bg, m, c, r);
}

/* sub_0803F710: draw the whole layer at its position (room entry). */
void ws_draw(s32 bg) {
	struct BgInfo* b = BGINFO(bg);
	struct BgMeta* m = b->meta;
	s32 xi = (u16) (b->x >> 16), yi = (u16) (b->y >> 16);
	int w = room_layer(bg);
	if (w) ROOMMETA[bg] = m;
	if (bg == 1) {
		/* BG1 alone is redrawn after the map screen, which used the other wide maps' VRAM
		 * too: draw them again at the next frame (on room entry they're drawn next anyway) */
		SHOWN[2] = SHOWN[3] = 0;
	}
	/* the camera stays where the game put it: moving it here would move Soma in the room
	 * (his place is kept relative to the camera); ws_scroll brings BG1 inside the room's
	 * edges in the next frames, as ordinary scrolling the game follows */
	SHADOW_BGOFS[bg * 2] = (u16) xi;
	SHADOW_BGOFS[bg * 2 + 1] = (u16) yi;
	if (!w) {    /* as the game: 32x32 from (x/8, y/8) */
		volatile u16* base = (volatile u16*) (0x0600E000 + (bg << 11));
		u16 c0 = xi >> 3, r = yi >> 3;
		for (int j = 0; j < 32; ++j, ++r) {
			u16 c = c0;
			for (int i = 0; i < 32; ++i, ++c) base[(c & 31) + (r & 31) * 32] = (u16) TileAt(m, c, r);
		}
		return;
	}
	draw_wide(bg);
	SHOWN[bg] = 1;
}

/* after the shadow registers are copied to the hardware (vblank): the room layers whose
 * maps are wide get their 64x32 map */
/* the opening scenes (game mode 7: the stairs, the shrine) are 240 px of 32-column maps; their
 * columns 30-31 (never on the GBA's screen) are empty, showing a purple backing layer in the
 * margins. Each frame they get a copy of columns 0-1, so the scene wraps round (W-5). */
static void intro_edges(void) {
	if (*(volatile u8*) 0x02000010 != 7) return;
	for (int bg = 1; bg <= 3; ++bg) {
		u16 c = SHADOW_BGCNT[bg];
		if (c & 0xC000) continue;                      /* 32x32 text maps only */
		volatile u16* m = (volatile u16*) (0x06000000 + ((c >> 8) & 31) * 0x800);
		for (int r = 0; r < 32; ++r) {
			m[r * 32 + 30] = m[r * 32];
			m[r * 32 + 31] = m[r * 32 + 1];
		}
	}
}

void ws_bgcnt(void) {
	intro_edges();
	for (int bg = 1; bg <= 3; ++bg) {
		int w = wide(bg);
		/* back from a menu or the map (which used this VRAM): the game redraws its own maps
		 * (or keeps them); the wide one is drawn again here */
		if (w && !SHOWN[bg]) draw_wide(bg);
		SHOWN[bg] = (u8) w;
		if (w) HW_BGCNT[bg] = (u16) ((SHADOW_BGCNT[bg] & 0x20FF) | ((2 * bg) << 8) | 0x4000);
	}
	/* BG0 (HUD, text) 64 wide while BG1 is: its right half (screenblock 29, BG1's old map) is
	 * blank, so the HUD's own columns don't wrap into the right margin (W-3) */
	if (wide(1) && (SHADOW_BGCNT[0] & 0xDF0C) == (28 << 8)) {   /* the HUD's setup (charbase 0), not dialogue's */
		HW_BGCNT[0] = (u16) (SHADOW_BGCNT[0] | 0x4000);
		/* its columns 30-31 (never on the GBA's screen unscrolled) hold leftovers: blank */
		if ((SHADOW_BGOFS[0] & 0x1FF) == 0) {
			volatile u16* m = (volatile u16*) 0x0600E000;
			for (int r = 0; r < 32; ++r) m[r * 32 + 30] = m[r * 32 + 31] = 0;
		}
	}
}

/* Menus (file select, name entry; in play, the pause menu): 240-px screens on 32-column maps,
 * whose edges wrap into the margins. Window 0 covers the GBA's x 1-238 (GBA DS keeps a window
 * edge on the picture's edge only at x 0 / 240, so the margins fall outside it) and outside
 * it only the backdrop shows, which these screens' palettes set to their background colour
 * (W-5). Not when the game uses its windows itself. */
#define SHADOW_WIN ((volatile u16*) 0x03002C98)   /* gDisplayRegisters.win0H .. */
#define HW_WIN ((volatile u16*) 0x04000040)
static int menu_clip(u16 d) {
	if (d & 7) return 0;                              /* text mode only */
	if (!(d & 0x0F00)) return 0;                      /* no layer shown (a fade, a transition) */
	int gm = *(volatile u8*) 0x02000010;
	if (gm == 2) {
	} else if (gm == 4) {
		for (int bg = 1; bg <= 3; ++bg)               /* a room shown (the pause menu hides */
			if ((d & (0x100 << bg)) && wide(bg)) return 0;   /* the room's layers, keeps their setup) */
	} else {
		return 0;
	}
	if ((d & 0x2000) && SHADOW_WIN[0]) return 0;      /* the game's own windows */
	if ((d & 0x4000) && SHADOW_WIN[1]) return 0;
	if (d & 0x8000) return 0;
	return 1;
}

/* the DISPCNT write in the main loop (vblank): returns the value to write */
u16 ws_dispcnt(void) {
	u16 d = SHADOW_DISPCNT;
	if (menu_clip(d)) {
		HW_WIN[0] = (1 << 8) | 239;                   /* WIN0H: x 1-238 */
		HW_WIN[2] = 160;                              /* WIN0V: all lines */
		HW_WIN[4] = (u16) ((SHADOW_WIN[4] & 0xFF00) | 0x3F);   /* WININ: everything in window 0 */
		HW_WIN[5] = (u16) ((SHADOW_WIN[5] & 0xFF00) | 0x20);   /* WINOUT: the backdrop (and fades) */
		d |= 0x2000;
	}
	return d;
}
