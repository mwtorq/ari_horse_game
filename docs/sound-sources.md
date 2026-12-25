# Sound sources (shortlist, Dec 19, 2026)

Free sounds that may be committed to this public repo: CC0, or CC-BY with credit in
`unity/THIRD_PARTY_NOTICES.md`. Real field recordings come first, because realism is the ship bar.

## Use first

Prefer modern recordings at 44.1 kHz or more, ideally 24-bit; check the spectrum reaches past 10 kHz and the hiss sits 40 dB or more below the hits. In use now: MrFizzywig, swiftoid, maciejadach, skitchscharff, tedluberg, SGAK, Luisa_Sanchez (hooves); Fission9, aglinder, PMarcy, NachtmahrTV (steps); Kubuzz, foxen10, bruno.auzet, o_ciz, black_trillium, ohmypro (voice, chewing); mrrap4food 619069 (hard breaths and fluttering blows, CC0; B1428 replaced metaepitome 275388, whose breaths had whistly peaks at 1.1, 2.7 and 5.2 kHz that the user heard as unnatural); nigelcoop, Zott820, Sacha.Julien, richwise, qubodup (single spot calls, spectral-gated); Bansemer, felix.blume, HECKFRICKER, jsbarrett, arelitron (owls, crickets, coyote, rooster for dusk, night and dawn). No continuous beds since v5: the user heard every bed as noise. Check beds for hiss in their quiet moments too: energy at 6 to 12 kHz should sit 10 dB or more under 500 Hz to 2 kHz (richwise 815552 and Garuda1982 639459 failed this). Also scan beds for sustained tonal lines (engines, generators, chainsaws) and insect buzz bursts at 3 to 6 kHz; SamuelGremaud 466072 failed this (drone at 70 and 105 Hz, read as "saws or lawnmowers").

| Source | License | What it gives us | Notes |
|---|---|---|---|
| Craig Smith, "Red Lib" and "SSE" libraries on Freesound (user `craigsmith`) | CC0 | **Dropped Dec 19 for fidelity:** vintage tape, band-limited and hissy; sounded grainy on device. Use only for distant or radio-style sounds. | Packs: 27162, 27164, 37701. |
| Freesound, filtered to CC0 (and CC-BY 4.0 with credit) | CC0 / CC-BY | Ambience beds (pasture with birds, forest, surf, desert wind, snow wind, town square, city traffic, underwater), boots on each surface, gate creaks, hand pumps, hay, brushes, saddle leather, bit jingles. | Check each sound's license on its own page. Never use CC-BY-NC or Sampling+. |
| [Kenney "RPG Audio"](https://www.kenney.nl/assets/rpg-audio) | CC0 | Clothing foley, footsteps, creaks, small handling sounds. | Game-ready and clean; good for UI and small actions, less so for hooves. |
| [OpenGameArt "Footsteps on different surfaces"](https://opengameart.org/content/footsteps-on-different-surfaces) (congusbongus) | CC-BY 3.0 | Boots on hard floor, grass, gravel, metal, tile, water, wood. | Credit needed. |
| [OpenGameArt "4 dry snow steps"](https://opengameart.org/content/4-dry-snow-steps), ["9 wet snow steps"](https://opengameart.org/content/9-wet-snow-steps) | check page | Snow footsteps for the tundra. | Confirm the license before use. |

## Backup only

| Source | License | Why only backup |
|---|---|---|
| [OpenGameArt "Horse gallop on different surfaces"](https://opengameart.org/node/167525) (congusbongus) | CC-BY 4.0 / CC0 mix | Very small files (45 KB for all of them), so low fidelity. |

## Not allowed in this repo

Pixabay and Mixkit (their licenses bar redistributing the files themselves), ElevenLabs generated sounds,
BBC Sound Effects (non-commercial only), Sonniss GDC bundles (royalty-free, but not for redistribution as
files), Artlist, Motion Array, Unity Asset Store and Fab packs (paid or no redistribution).

## Getting the files

This build machine's network does not reach freesound.org, cdn.freesound.org, opengameart.org or kenney.nl
by default; those hosts must be allowed in the environment first. Freesound's full-quality downloads need a
signed-in account; its high-quality previews (OGG) do not, and carry the same license.
