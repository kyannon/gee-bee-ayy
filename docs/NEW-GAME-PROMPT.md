# Starting a new game: the prompt

Copy this into a new session attached to `kyannon/gee-bee-ayy` (and `kyannon/gba-ds`
for its tools), fill in the brackets, and attach the ROM. Delete the optional lines
you don't need.

```
New widescreen game for Gee Bee Ayy: [GAME TITLE] ([REGION], game code [XXXX] if known).
ROM attached: [file name]. [Optional: battery save attached: file name.]
[Optional: states attached from the web player: names and what each shows.]

Follow CLAUDE.md, docs/BUILDING-A-PATCH.md and docs/TESTING.md in kyannon/gee-bee-ayy:
1. Set up: attach kyannon/gba-ds and build its host tools; run tools/wsp.py selftest.
   Create branch game/[slug] from main and games/[slug]/ with tools/wsp.py new.
2. Look first: raw 16:9 shots of a spread of moments, and a short report of what the
   margins show (junk, wrap-around, culled sprites, HUD) before writing fixes.
3. Write the rules in games/[slug]/README.md, then build the 16:9 patch. Change the
   game's behaviour as needed (camera clamps, the player's place on screen, culling,
   activation ranges, tile streaming, HUD) so the wider picture is right.
4. Make save states for the edge cases (level edges, fast scrolling, crowded
   moments, HUD, menus/cut-scenes, plus: [specific moments you want]), each with
   its GBA DS preview. Send me the .ips, the states and a contact sheet with a
   short note of what to check in the web player's wide view.
5. After I confirm 16:9, do 16:10, then 4:3, sending each the same way.
Push the branch as you go; don't merge into main until I say the game is good.

[Optional priorities / preferences, e.g.: "keep the HUD centred", "gameplay levels
matter most; menus can stay 240 wide", "the player should stay centred even at
level edges if possible".]
```

## Follow-ups in the same session

- *"16:9 looks good, go on to 16:10."* / *"…to 4:3."*
- *"In state 03, [what's wrong]."* (attach a screenshot or a new `.ss` from the web
  player's Save State if the moment isn't one of the states.)
- *"The game is good: merge it."*: the session merges `main` into the branch, runs
  `tools/wsp.py check`, updates the root README's table and merges into `main`.
