## backlog: Open

| B1814 | Travel to the City Bank lands at the Grand Theater next door | built, awaiting your check | User → coordinator | 2026-12-27 | User (8:52 PM CST): "teleport to bank takes you to Grand Theater, instead of bank (which is next door)". Cause: the Grand Theater's stage door lets people out on the street within 100 m of the bank, and map travel took that for the way into the bank. The Opera House had the same mistake; no other city landmark did. Built: a landmark with a door of its own is always reached at that door (WorldMap.cs), and the build fails if a trip ends at another landmark's door. | B1477 |
| B1816 | City Wheel and Carousel: buy a ticket, get on and ride, and they turn | built, awaiting your check | User → coordinator | 2026-12-27 | User (8:53 PM CST): "can't get tickets to get on Ferris wheel", "it also doesn't move"; (8:54 PM CST): "Carousel should also sell tickets and spin and be able to get on". Built: both turn while they are open (WorldRide.cs), sell tickets for 5 coins, stop for you, and you ride in an open car of the wheel or astride a carousel horse (RanchPlayer.Ride.cs). The build turns both all the way around and fails if a car or a horse runs into anything. | B1418, B1622 |

## decisions: World map and places

- **Dec 27, 8:53 PM and 8:54 PM:** the City Wheel turns and sells tickets to ride it, and "Carousel should also sell tickets and spin and be able to get on" (B1816).
