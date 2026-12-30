# Rider avatar detail pass

File changed (working tree only, not committed): `/agent/repos/ari_horse_game/web-3d-game/src/game/avatar.ts` (+505 / -143).
Public API is unchanged: `dressFromLook`, `Avatar.update`, `makeAvatar`, `hipY`, `setHelmet`, `attachPhone`, `Dress`, `AVATAR_HEIGHT`, joint names and `hairSwing` all behave as before. All materials are `MeshStandardMaterial` and the colors come from the player's outfit, with no pink tinting. The phone is still a box.

## Changes
- **Body.** Pelvis and torso lofts now use 36 radial segments and subdiv 6, with extra rings at the hip, waist and ribs. The torso has a rounded crew-collar torus on sleeved shirts. Hoodies get drawcord capsules. The apron loft is denser.
- **Arms.**
  - Limbs use 30–32 radial segments and finer profiles. There are soft blend spheres at the shoulder cap, elbow and a new wrist.
  - Short sleeves are rounded and have a hem torus. Long sleeves have a rounded cuff capsule and edge torus.
  - Hands are now a palm, knuckle bar, four finger capsules with a slight curl, and a thumb base plus thumb capsule.
- **Legs and feet.**
  - Limbs use 32 radial segments. There are blend spheres at the hip (shrunk and tucked inward), knee and a new ankle. Shorts get a rounded hem torus.
  - Boots have a flared top and a padded collar torus. Laces are three rounded capsules plus a tongue.
  - The foot loft has 32 radial segments and a rounded heel ring. Soles are darkened (or grayed for white shoes) with vertex-color shading on a standard material.
- **Head and face.**
  - The head is a 96×64 sphere. A new `buildFace()` adds a 3D nose (bridge, tip, nostril wings), upper and lower lips, skin eyelid lozenges, 3D lash arcs, a glossy transparent eye dome and rounder ears with lobes.
  - Face features sit in a group that scales for child avatars.
  - The hat is now a lathe brim and crown with a band.
  - The helmet is smoother and has a base rim.
- **Hair** (new module helpers `lock()`, `ball()`, `hash()`; strands come from `dollKit.strand`).
  - Crown and back caps are 72×40.
  - Strand-ribbon bangs now appear on every long-cut style (replacing the old bang sphere on bobs).
  - Long and wavy-long hair has two layers of 13 wide ribbons that follow head curvature, plus 4 face-framing ribbons per side on top of the existing lofts.
  - Bob hair has a back strand fan plus side locks, and its lathe skirt ends further back so the vertical block edges no longer show beside the face.
  - Ponytail has 6–9 strands plus a knot. Pigtails have 6 strands plus a puff per side. The braid has 13 segments and a strand tuft. The bun has double wrap rings and a tie.
  - Short hair uses swept fringe, temple and nape strands instead of flat tuft spheres. Elder curls are denser.

## Verification
- `npx tsc --noEmit` reports no errors in `avatar.ts`. The only error is in `src/game/Game.ts(1767)` (`"foot"` vs `"ride"` comparison), which is another worker's uncommitted edit and not part of this task.
- I checked front, back and close-up renders in headless Chrome using a temporary harness. I deleted the harness; the shots are in `/tmp/rider-shots/`.

## Notes and risks
- Someone reverted `avatar.ts` in the working tree twice (a stash or checkout) while I worked, and I re-applied my changes both times. Please check the file is still modified before committing. A backup is at `/tmp/rider-shots/avatar.final.ts`.
- The pelvis still reads as a rounded bowl (the original loft design). I did not change the overall silhouette.
- The boot shaft and foot can differ in shade because only the foot uses vertex colors.
- Per-avatar triangle count is higher (head 96×64, denser hair), which may matter with many NPCs. Lower the head segments in `build()` or the hair `radial` values if a frame-time budget requires it.
