## backlog: Open

| B1551 | Castle Ruins has floating objects: seat every lintel and loose stone, and make the walls read as weathered masonry | done: confirmed live by the user, Dec 26 ("Castle Ruins look a lot better") | User → coordinator | 2026-12-25 | User, 7:53 PM CST, with a screenshot: "Castle Ruins has floating objects". The walls, gateway and towers are rebuilt as one-piece weathered masonry (`unity/Tools/world/ruins_art.py`), and `FloatCheck.cs` fails the build when any stone piece of a town or landmark model is held by nothing. It also found a pair of cathedral statue brackets and an apartment tower's roof hut hanging in the air, both fixed. The masonry pass is the coordinator's addition. | B1434 |
| B1680 | Go inside the Old Quarry, like a mine | open | User → coordinator | 2026-12-26 | User, 10:28 AM CST: "can go in Old Quarry - like a mine, etc." The quarry becomes a place you walk into and explore, like the Gem Mine. | B711 |
| B1678 | Travel to Mirror Lake lands on the shore, not in the lake | open | User → coordinator | 2026-12-26 | User, 10:27 AM CST: "teleport to Mirror Lake dropped me in the middle of the lake". You land on the shore facing the lake, and a check stops any travel spot from being in water. | B1477 |

## decisions: World map and places

- **Dec 26, 10:28 AM:** "can go in Old Quarry - like a mine, etc.": the Old Quarry is a place you can go into and explore, like the Gem Mine (B1680).
