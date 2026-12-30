# 3D character & horse appearance spec (from Project chat + storyboards)

Sources reviewed: Project chat user messages (Nov 11 → Nov 25), `preferences.md`, `internal/concept-art-acceptance.md`, latest sheets `media/concept-art/people-options-all-v12.jpg`, `horse-options-all-v12.jpg`, `art-direction-rider-and-horse-v8.jpg`, storyboard `nyc-opening/00-nyc-opening-storyboard-overview.jpg`, `01-ots-couch-nyc-phone-screen-v12.jpg`, `02b-age-five-riding-lesson-horse.jpg`, and `references/barbie-person-and-horse.webp`.

## How the user's direction stacks (later wins only where it overlaps)

| Date | User said | Governs |
|---|---|---|
| Nov 11 | "design a character male or female… shirts, pants, shoes, hair, skin… beginning horse is a morgan… tan, brown, bay, black… choose a name for you and your horse… realistic but also a little tiny bit cartoony" | **What** exists (catalog, onboarding) |
| Nov 11 | Locked catalog (shirts/pants/shoes/hair/skin/Morgan colors/tack), all unlocked at start | **What** options |
| Nov 12 | v12 = Horse Tales cover × horse-options v8 | Palette, lighting, coat colors/markings, tack look |
| Nov 25 | "dont worry about the colors change more how they physically look", "not chunky", "barbie", "connect body parts and make similar features as this photo", "don't worry about clothes and tack" | **Body form only** (proportions, connected smooth surfaces, doll features) |

So: Barbie reference = body shape & surface. Catalog + v12 = colors, hair, clothes, horse breed/coats, tack. The current build's teal bun hair and cream "Lychee" coat were copied from the Barbie screenshot's colors, which the user said to ignore — both are off-catalog and must change.

## Playable character

- Creator at first launch: male or female; player name; then horse (Morgan color, horse name, Western or English tack). Every option unlocked.
- Body (Barbie form): adult, female ≈1.68 m, male ≈1.78 m; slim, long legs (legs ≈ 52% of height), narrow waist, slender limbs, smooth continuous joints (no visible ball seams), sculpted solid hair masses, soft clearcoat sheen. Not chunky.
- Face ("realistic, a tiny bit cartoony"): almond eyes ~1.3× realistic size with dark iris, white catch-light, upper lashes; small nose; soft lips; light blush. Not the huge-eyed v6 Horse Club look (superseded).
- Skin: light `#f2d0b8`, dark `#5a3828` (only two).
- Hair, girls: long past shoulders, short bob, wavy long, wavy bob, braid, pigtails, ponytail, bun. Boys: pretty short, short ponytail (no bald). Colors: brown `#5a3a24`, black `#1a1410`, blonde `#d8b878`.
- Shirts: red long-sleeve plaid, blue long-sleeve plaid, cream tee with brown rearing horse, tan sweater with horse.
- Pants: Western jeans (dark denim + brown belt), English jodhpurs (tan, darker knee patches), blue jean shorts.
- Shoes: short English paddock boots (brown, laced), tall Western boots (brown, stitched, single heel).
- Riding: helmet when mounted (storyboard/art-direction v8: navy; childhood flashback: pink).
- Defaults if the player skips: female, light skin, brown ponytail, red plaid, jodhpurs, paddock boots.
- Storyboard self (NYC couch, v12): young adult, curly brown hair, beige hoodie, jeans, pastel-pink rubbery phone — use for the opening cutscene look.

## NPCs

- Same doll base and face rules as the player; natural hair colors only (brown/black/blonde/auburn/grey — no fantasy colors); varied skin tones; role-appropriate ranch clothes in the catalog's style (plaid, tees, jeans, jods, boots, aprons for shopkeepers).
- Mom: heard on the phone call only (no on-screen model needed).
- Great-grandma Nina (flashback/photo only): grey curly short hair, cream cardigan, floral blouse, olive trousers.

## Horses

- Starter is a Morgan. Coats (v12): tan (tan body + tan/flaxen mane), black, brown (black mane), white (white mane, grey hooves), bay (red-brown body, black mane/tail/lower legs). Markings from v12: star/blaze and white socks on several coats.
- Body form (Barbie reference): slender, long legs, long arched neck, refined head, large expressive dark eyes, side-draped sculpted mane, long flowing tail, one connected smooth surface. Morgan character comes from color/markings and a slightly fuller neck crest — still not chunky.
- Tack: Western or English, brown or black saddle + bridle; English pad quilted navy, Western blanket patterned (v12); front/back leg boots brown/black; English set includes martingale (user, Nov 25).
- Childhood lesson horse (storyboard 02b): old shaggy brown horse, dark mane — usable as a flashback/NPC horse.

## Story hook relevant to visuals

The ranch is great-grandma Nina's farm, inherited run-down (storyboard 04/05: red barn then vs. weathered now). Ranch upgrades can restore it.

User correction (Nov 26): **Mom calls** to say great-grandma passed away — there is no "Uncle Hal" (storyboard frame 4's text from "Uncle Hal" is superseded). Opening order: NYC couch + pink phone childhood video → incoming call from Mom (subtitled) → Mom sends then/now farm photos → moving upstate → arrive at the farm.

## Implementation mapping (web-3d-game)

- `src/game/dollKit.ts` swept-surface toolkit; `src/game/avatar.ts` creator-driven avatar (catalog hair/clothes/skin, helmet when mounted); `src/game/horseModel.ts` Morgan coats + markings, jointed legs, Western/English tack + martingale; NPC looks restricted to natural colors in `systems/npcs.ts`; outfit/tack shop items aligned to the catalog in `systems/shops.ts`.

## Farm name (user request, Nov 26 2026)

- The farm name is part of the profile. The creator asks for it alongside the player and horse names. It's free text, trimmed and capped at 24 characters, and a blank name falls back to "Emerald Pasture".
- It's stored in the save (`PlayerState.farmName`) and the profile list (`ProfileMeta.farmName`), so the title screen can show it.
- In the world it's drawn on the barn's painted sign and the ranch-gate label, both redrawn live via `World.setFarmName`. The opening dialogue uses it too: Mom calls it "Great-Grandma Nina's farm, <farm name>", and the arrival title shows it.
- Planned: a "Rename farm" option in the pause menu so it can be changed after creation. Old saves without the field load as "Emerald Pasture".
