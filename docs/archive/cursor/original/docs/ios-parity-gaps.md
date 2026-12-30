# iOS ↔ web-3d parity gaps (100% required)

Hard rule: **no cut scope**. Every A Horse Chapter / web-3d feature must work on native SpriteKit iOS. This table is the source of truth until all rows are `Done`.

Legend: `Missing` · `Partial` · `Done`

Proof note: `Done` requires a playable SideStore IPA path. Rows marked Done below shipped on CI-green `#29` builds (SideStore job) with the listed loop in-game.

| ID | Feature (web source) | iOS status | Notes |
|----|----------------------|------------|-------|
| P01 | Title + multi-profile save (`profiles.ts`, `opening.ts`) | Done | Multi-profile + lastPlayed sort + relative “Played … ago” |
| P02 | Full creator catalog (`appearance.ts`) | Done | Skin medium; auburn/gray hair; chestnut/palomino coats |
| P03 | NYC opening story (Mom call, Nina, then/now farm) | Partial | B10 [#34](https://github.com/mwtorq/ari_horse_game/pull/34): interactive apartment/phone/call/photos/drive (was text slideshow); awaiting SideStore confirm |
| P04 | Day clock 24min=24h (`dayClock.ts`) | Done | DayClock minutes, night tint, house sleep→7 AM |
| P05 | Economy coins/XP/levels 1–50 | Done | Coins/XP/Lv1–50, level-up coins, HUD Lv+XP% |
| P06 | Horse needs + tick (`horses.ts`) | Done | Needs tick; care; energy gates speed; HUD H/W/C/E/♡ |
| P07 | 5 stalls, pasture turnout, lead/mount/dismount | Done | Lead + rope line; stalls; coat swap; turnout; mount/dismount |
| P08 | Free hay/grain (max 5), well water | Done | Cap 5 loft refill; well/water; water_bucket boost |
| P09 | Wash/brush/feed/clothes/tack care area | Done | Care hubs +wardrobe live look + PackSheet |
| P10 | Town shops ×7 + sell-to-NPC (`shops.ts`) | Done | 7 shops + buy/sell-back buyer lists |
| P11 | Rosa market / Juan breeding / XP horses | Done | Rosa Lv-gated tiers + Juan breed with coat mix foals |
| P12 | Wild horses tame tiers (`horses.ts`) | Done | Tiered tame + skittish low-bond flee |
| P13 | Shows: jump/dressage/barrel/race (`showRuntime.ts`) | Done | Live courses + fence rails fall on fault + combo bonus |
| P14 | Gaits halt→gallop + dressage moves | Done | Full gait pad + Dress. cycle passage/piaffe/pirouette |
| P15 | Farming plots + seeds/tools (`shops`/`playerState`) | Done | 8 plots plant/water/harvest; rake + nutrients |
| P16 | Mower (10 coins) + lawn growth | Done | Mark buy + mow; live lawn tint; overnight grow |
| P17 | Auto-care L3 / 225 (`auto_care`) | Done | Buy upgrade; slower drain; loft drip |
| P18 | Discovery + fast travel after visit | Done | explored + Travel; trailer far routes |
| P19 | Quests daily trail + NPC (`quests.ts`) | Done | Trail + NPC + Nina story chain → town → show → restore |
| P20 | House spawn + debris/weathered ranch | Done | Painterly house; debris; paint clears debris |
| P21 | Resources gather (wood/herb/gem/shell/apple) | Done | Orchard/forest/beach/meadow + gem/crystal chances |
| P22 | Locale audio beds | Done | Named bed IDs + interact/clear/fault/pickup SFX |
| P23 | Look parity: Ride and Rescue proportions | Done | B9 engine v4: longer legs, refined head, connected neck + soft shadows |
| P24 | SideStore + App Store CI | Done | `.github/workflows/build-ios-ipa.yml` (+ #33 pbxproj fix folded into B9) |
| P25 | Graphics: Horse Tales / Ride and Rescue immersive look | Partial | #35 (2D Metal/SpriteKit) **closed** as superseded by **#36** SceneKit 3D (AHG-43). Device/HT gate still open on #36. |

Update this file whenever a feature lands. Do not mark Done without playable proof on device/IPA.
