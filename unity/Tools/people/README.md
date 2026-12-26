# People build scripts

These rebuild everything in `unity/Assets/People/Art` and `Data`. The Unity side (`Assets/People/Editor/PeopleBuilder.cs`) turns that into materials, animator controllers and prefabs at build time. Licenses: `Assets/People/LICENSES.md`.

## What gets built

- `Rider_F.fbx`, `Rider_M.fbx`: the player. Every onboarding option from `docs/build-handoff.md` section 2 is its own skinned mesh on one rig. `RiderAppearance` (runtime) turns the worn ones on and hides skin under clothes.
  - Shirts: red plaid, blue plaid, tee with a rearing horse, sweater with a horse. Pants: Western jeans, English jods, jean shorts. Shoes: short English boots, long Western boots. Girl hair: long, short bob, wavy long, wavy bob, braid, pigtails, ponytail, bun. Boy hair: pretty short, short ponytail. Hair colours: brown, black, blonde. Skin: white, black.
  - Clips: `Idle` and `RideSit` (Western seat, hands at the horn). Walk comes from Rocketbox.
- `Townsfolk_<Name>.fbx`: shopkeepers Frank, Rosa, Juan, Mary, Gary, Ray, Mark (game-design-42 items 30 to 36); farm owners Heather, Arianna, Liz (37); show hosts Bob (racetrack), Abby (dressage), Hilary (jumping), Olivia (barrels) (38); stablehands Danny, Joe, Addie, Caroline (39).
  - Outfits can take half of a combined MakeHuman suit (`'female_casualsuit01:bottom'`) and reuse a texture already in `Art/Textures` (the riders' plaid and denim). `boots='over'` tucks breeches into tall boots.
- `Mer_<Name>.fbx`: merfolk Marina, Nereus, Coralyn, Thalassa, Delphine, Ondine, Triton, Caspian (`build_merfolk.py`; its `LOOKS` are ten more on the same bodies, by materials only): MakeHuman top, procedural scaled tail and fluke on new `tail_01..06` bones (leg bones removed, so they import as Generic), clips `Idle` (treading water) and `Swim` (prone, tail strokes). Tail textures from `mer_textures.py`.
- `RB_*.fbx`: Microsoft Rocketbox background people and the idle, walk and talk clips. The clips are re-exported by `fix_rb_clips.py` so their rest pose is a Rocketbox model's bind pose (the originals rest on their first frame, which Unity's Humanoid took as the reference pose).
- `Animations/MH_*.fbx`: the same clips retargeted onto the MakeHuman skeleton by `retarget_mh.py` (Rosa for F, Frank for M), matching every limb direction per frame, while the trunk and head turn by as much as the source's (B1641). MakeHuman townsfolk and riders play these; Rocketbox people play `RB_*`. The walk clips keep their forward travel as root motion (dropped), and `PersonWander` scales walk speed by hip height (F 1.222 m/s at 0.923 m hips, M 1.012 m/s at 0.895 m) so feet don't slide.

## Setup

- Python 3 with `pip install bpy numpy pillow` (Blender 5.x as a module).
- MPFB2 source: `git clone https://github.com/makehumancommunity/mpfb2` (use `src/mpfb`).
- MakeHuman CC0 asset packs, unzipped into one data folder: makehuman_system_assets, skins01, hair01, shirts01, pants01, shoes01 from [the asset pack page](https://static.makehumancommunity.org/assets/assetpacks/index.html).
- Microsoft Rocketbox: `git clone --filter=blob:none --sparse https://github.com/microsoft/Microsoft-Rocketbox`, then sparse-add the avatars and clips listed in `prep_rocketbox.py`.

Always run Python with `-I`: MPFB ships a `types.py` that hides the standard library one.

## Commands

```bash
P=unity/Assets/People
for s in f m; do python3 -I unity/Tools/people/build_player.py -- $s <mpfb2>/src/mpfb <mh_data> build/people; done
cp build/people/Models/Rider_*.fbx $P/Art/Models/
python3 -I unity/Tools/people/make_tee.py $P                    # needs bpy: the tees' ribbing, hems, seams and folds (B1640)
python3 -I unity/Tools/people/make_horse_prints.py unity/Assets  # needs bpy: the horses on the tee and the sweater
python3 -I unity/Tools/people/make_textures.py build/people <mh_data> $P
python3 -I unity/Tools/people/build_townsfolk.py -- <mpfb2>/src/mpfb <mh_data> $P
python3 -I unity/Tools/people/build_merfolk.py -- <mpfb2>/src/mpfb <mh_data> $P
python3 -I unity/Tools/people/prep_rocketbox.py <Microsoft-Rocketbox> $P
A=<Microsoft-Rocketbox>/Assets/Animations; M=$P/Art/Models; N=$P/Art/Animations
for c in "F_Idle static/f_idle_neutral_01 Female_Adult_04 Rosa" "F_Walk xy/f_walk_neutral_01 Female_Adult_04 Rosa" "F_Talk static/f_gestic_talk_neutral_01 Female_Adult_04 Rosa" \
         "M_Idle static/m_idle_neutral_01 Male_Adult_05 Frank" "M_Walk xy/m_walk_neutral_01 Male_Adult_05 Frank" "M_Talk static/m_gestic_talk_neutral_01 Male_Adult_05 Frank" \
         "F_Idle2 static/f_idle_neutral_02 Female_Adult_04 Rosa" "F_Idle3 static/f_idle_look_around_01 Female_Adult_04 Rosa" "F_Walk2 xy/f_walk_stroll_01 Female_Adult_04 Rosa" \
         "F_Walk3 xy/f_walk_neutral_02 Female_Adult_04 Rosa" "F_Listen static/f_gestic_listen_neutral_01 Female_Adult_04 Rosa" \
         "M_Idle2 static/m_idle_neutral_02 Male_Adult_05 Frank" "M_Idle3 static/m_idle_look_around_01 Male_Adult_05 Frank" "M_Walk2 xy/m_walk_stroll_01 Male_Adult_05 Frank" \
         "M_Walk3 xy/m_walk_neutral_02 Male_Adult_05 Frank" "M_Listen static/m_gestic_listen_neutral_01 Male_Adult_05 Frank" \
         "F_Sit static/f_sit_chair_idle_neutral_01 Female_Adult_04 Rosa 150" \
         "M_Sit static/m_sit_chair_idle_neutral_01 Male_Adult_05 Frank 150"; do   # the player on foot (B1526); only the MH_ files are kept
  set -- $c
  python3 -I unity/Tools/people/fix_rb_clips.py -- $A/all_animations_max_motextr_$2.max.fbx $M/RB_$3.fbx $N/RB_$1.fbx
  python3 -I unity/Tools/people/retarget_mh.py -- $N/RB_$1.fbx $M/Townsfolk_$4.fbx $N/MH_$1.fbx $5
done
# the player's jog and run, from recordings of real runners (B1623); <cmu> holds the BVH files of github.com/una-dinosauria/cmu-mocap
run() { python3 -I unity/Tools/people/mocap_run.py <cmu>/$1.bvh $M/$2.fbx $N/MH_$3_Walk.fbx $N/MH_$3_$4.fbx -1 $5 $6; }
run 09_10 Rider_F F Run 3.4 164; run 35_26 Rider_M M Run 3.4 162; run 78_12 Rider_F F RunFast 7 214; run 78_12 Rider_M M RunFast 7 210
for g in F M; do python3 -I unity/Tools/people/rest_first.py $N/MH_${g}_Walk.fbx $N/MH_${g}_RunWalk.fbx; done   # the player's own copy of the walk, starting with the rest pose
python3 -I unity/Tools/people/run_feet.py $N unity/Assets/Ranch/Scripts/RunFeet.cs   # how the feet tip through a stride
for f in $N/MH_*.fbx $N/RB_*.fbx; do python3 -I unity/Tools/people/rest_first.py $f $f; done   # last of the clip steps: every clip starts with the rest pose (B1641)
# the player's swim strokes, from recordings of real swimmers (B1667)
python3 -I unity/Tools/people/swim_stroke.py <cmu>/125_06.bvh unity/Assets/Ranch/Scripts/SwimCrawl.cs
python3 -I unity/Tools/people/swim_stroke.py <cmu>/126_04.bvh unity/Assets/Ranch/Scripts/SwimBreast.cs breast
python3 -I unity/Tools/people/make_unity_data.py $P
python3 -I unity/Tools/people/make_wardrobe.py <mh_data> $P   # Ray's Clothing looks (B273); always after make_unity_data.py
# preview (Blender, not Unity):
python3 -I unity/Tools/people/preview.py -- $P/Art/Models/Rider_F.fbx $P out.png RideSit shirt=horseTee hair=braid hairColor=blonde
```

## Unity interface (for the ranch scene)

- Call `People.EditorTools.PeopleBuilder.EnsureBuilt()` before loading prefabs. It writes `Assets/People/Prefabs/` and `Assets/People/Generated/` (both git-ignored).
- `Prefabs/Rider.prefab` (female, default outfit), `Rider_F.prefab`, `Rider_M.prefab`: face +Z, 1 unit = 1 m, root at the feet. Child `SeatAnchor` marks the seat contact point in the RideSit pose. Animator states `Idle`, `Walk`, `RideSit`; parameters `Speed` (float) and `Riding` (bool).
- `Prefabs/Townsfolk_<Name>.prefab` and `Background_<Name>.prefab`: states `Idle`, `Walk`, `Talk`; parameters `Speed` and `Talking`. `PersonInfo` holds the name and role.
- Every townsfolk and background prefab has `People.PersonWander`: it idles, then strolls within `radius` metres of where it was placed (shopkeepers 0, standing behind their counters; hosts 4, farm owners 6, stablehands 7, background 10), and stands still while the animator bool `Talking` is on. Within `greetDistance` (3.2 m) of the main camera it stops, turns to the player and plays a short talk gesture (at most every 25 s); within `lookDistance` (9 m) its head follows the player with look-at IK (IK pass on in the NPC controllers). People already chatting just look over. It does nothing more than 120 m from the main camera.
- Farm owners, show hosts and the 8 town plaza people: `People.EditorTools.CastPlacer.PlaceWorldCast(parent)` places them from `Data/cast_spots.json`, where each spot is an offset (dx, dz) from its place centre in `Assets/World/Data/world.json` "places", so they follow the world when places move. Optional `dy` lifts a spot above the floor (the merfolk in the hidden sea city "mercity", using `World.WorldSea.GroundAt`). City street people use place "city". Call it after the world is built. The stablehands (Danny, Joe, Addie, Caroline) stand in town next to Mark's Equipment, where they are hired. Spots with `place = "ranch"` are left to the ranch scene. `PersonInfo.place` says where each person belongs.
- `Prefabs/Mer_<Name>.prefab`: states `Idle`, `Swim`, float `Speed`; `People.MerWander` hovers and swims to points within 12 m (and 2.5 m up or down) of where it is placed. Place them in the underwater city.
- Change the look at runtime: `GetComponent<People.RiderAppearance>().Set("shirt", "horseTee")` (also `pants`, `shoes`, `hair`, `hairColor`, `skin`).
