<!-- Weekly copy of docs/game-design-42.md on the ongoing branch, Dec 29, 2026, 2:56 PM Central. Edit the original, not this. -->

> **About this file.** Copied from the old Cursor Project store (Dec 2026). "the user" in Source and Detail columns is an old nickname; read each credit as "the user," and never address the user by a name. Links to `bc-…` agents, `internal/` and `media/` paths, `preferences.md` and `world-map-guide.md` point to the old store and are not in this repo. Status text predates the Unity move and the Nov 29 "Stop"; update rows rather than trusting them.

# Game design checklist (canonical)

Recovered from the message the user shared with [Playable 3D horse game](bc-93542873-8f05-56a1-8f43-c3ead97e1fb9) (2026-11-26). This is the full-world design scope for iOS + web. Later bugs/requests live in [request-backlog.md](./request-backlog.md). Preferences and storyboards still apply.

## Implementation list

1. Daily tasks (trail adventures)
2. In-game coins (common) and XP (harder to get)
3. Near horse: (F) feed, (M) mount, (B) brush, (L) lead
4. Coins buy: tack, outfits, food, ranch upgrades
5. Care area: wash, brush, feed, change clothes, change tack
6. When stopped: (D) dismount
7. Barn starts with 5 empty stalls
8. Tame wild horses, breed, buy horses
9. House on same property as stable; spawn in house each day; 48 live minutes = 24 game hours (B1755; was 24 live minutes)
10. Shows: jumping, dressage, barrel racing, racing
11. Jumping shows: guide the horse on a path; timing bar for when/how much to jump
12. Path to town with shops: treat (horse treats, human elixirs/snacks with buffs, boosted horse food/water); tack; clothes; equipment (jumps, barrels, trailer); plant (seeds, watering can, rake, nutrients, fast-grow / bigger-plant elixirs); sell grown plants to the gardener
13. Free well water; free hay (optional, makes horse faster); free grain — must feed and water the horse
14. Pasture turnout
15. Trailer to farther horse shows
16. Horse stats / specialties (show types, jumping, speed, turn, obedience, calmness)
17. Weekly shows (rotating kind)
18. Shows townspeople ask you to do
19. Shows at places on the map
20. Each townsperson has 1 daily quest for a reward
21. Unlimited levels (up to 50 until Dec 25, 2026)
22. Breeding better horses costs more resources/XP
23. Map unlocks via quests and exploring (starts small)
24. Map places: forests (resources), caves, mines (gems), beaches, town (shops, apartments, subdivisions), paths to other people’s houses/farms and yours
25. Farm: plant seeds that grow

## Daily schedule

26. Wake up  
27. Feed and water horses (hay optional / cheap to buy)  
28. Optional pasture turnout  
29. Free roam, then: show · collect resources · ride to town · swim at beach · explore · sidequests · daily quests · fancy the horse (brush, wash, tack, mane & tail)

## Townsfolk

> Densify: [`densify-data-format.md`](../internal/densify-data-format.md) · world map [`densify-worldmap-anchors.md`](../internal/densify-worldmap-anchors.md).

30. Frank — gardener (male)  
31. Rosa — horse seller (female)  
32. Juan — horse breeder (male)  
33. Mary — treat shop (female)  
34. Gary — tack shop (male)  
35. Ray — clothes shop (male)  
36. Mark — equipment shop (male)  
37. Heather / the player / Liz — farms 1–3 (female)  
38. Bob — racetrack; Abby — dressage; Hilary — jumping; Olivia — barrel racing  
39. Stablehands (hire at equipment): Danny, Joe, Addie, Caroline — different task strengths, show training specialties, speed/calmness/work ethic/care

## Gaits & show rules

40. Gaits: walk, trot, canter, gallop; dressage adds passage, piaffe, pirouette, collected walk/trot/canter  
41. Jumping: gallop locked; barrel racing: fast-turn button  
42. Sprint uses energy; unavailable in jumping and dressage

## Later requirements (not in original 42)

Tracked in [request-backlog.md](./request-backlog.md) and preferences: immersive realistic 3D on iOS (vast world, storyboards, Horse Tales / Ride and Rescue), hinged stall gates, interactive opening, gaits/hair/barn-door confirms (B1–B3), accounts, SideStore IPA, no Minecraft/pond ground, etc.

**World layout (the user sketch 2026-11-27):** canonical hub-and-spoke map, beaches (except busy city), scuba/mer-horse/cave/underwater rules — see **[world-map-guide.md](./world-map-guide.md)** and backlog **B106–B112**. Sketch: `media/concept-art/world-map-guide.jpg`.
