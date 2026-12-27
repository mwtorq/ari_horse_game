## decisions: How the user wants the work run

- **Dec 26, 4:54 PM:** "that build is not needed", "3524 also not needed": check build 3520 and the Android part of build 3524 were dropped, because newer builds cover the same changes.
  Build 3520 had already passed when the cancel reached it.
- **Dec 26, 5:14 PM:** "cancel 3532", "cancel other check builds running", "3513 and 3535 should be only builds running right now": check builds 3532, 3536 and 3537 were canceled so that the two download builds run alone.
- **Dec 26, 5:21 PM:** "I won't merge 1344 so you can get pet adoption process in it", "make 1344 and 1345 one pr", "put 1346 in 1344 too": work that is ready at about the same time goes into one PR with one check build.
  PR 1344 carried the streets below the Observation Tower, the Old Horseshoe Tavern, the exhibit floor and the new pet adoption steps (merged 5:43 PM).
- **Dec 26, 5:43 PM:** "main now": a MAIN PR can open before its 10th PR when the user asks.
  MAIN PR 1347 held the 9 PRs from 1327 through 1344, and the count started again at 0.
- **Dec 26, 5:53 PM:** "yes" to canceling the pets' picture check, build 3545, and at 5:57 PM "I canceled 3535 after ipa download": the pets are checked in download build 3541 instead.
- **Dec 26, 6:30 PM:** "Put all this work in one pr": PRs 1348 (pets in the car seats), 1349 (the dark box after a crash) and 1350 (closed shops, signs and Sports Center walls) are combined into PR 1350.
- **Dec 26, 6:38 PM:** "Cancel 3546": build 3546 is not needed, because the newer build 3548 carries everything in it.
- **Dec 26, 6:59 PM:** "You didn't let me know about 3541", "Now actually DO for 3548": the user is told within minutes when each download of a build is ready (iPhone and iPad, Android, Windows), each with its link.
- **Dec 26, 7:51 PM:** "I am going to cancel 3554 so the build from this fix supercedes it", and at 7:57 PM "cancel 3548": builds 3554 and 3548 give way to build 3556, which carries the closed-shop fix, the mer-horse horns and everything in the older two.
- **Dec 26, 7:59 PM:** "rule: from now on, when I give you a series of additions/updates/fixes/bug requests/etc., consolidate them all together into a single PR if at all possible": requests that arrive close together go into one PR, even when several threads do the work (B1754).

## backlog: Standing rules and bans

| B1754 | One PR for a series of requests | standing rule | User → coordinator | 2026-12-26 | User, 7:59 PM CST: "rule: from now on, when I give you a series of additions/updates/fixes/bug requests/etc., consolidate them all together into a single PR if at all possible". In CLAUDE.md under Repo and PRs. | |

## backlog: Open

| B1750 | Empty dark rectangle at the bottom of the iPhone screen after a crash | built, awaiting your check | User → coordinator | 2026-12-26 | User, 6:26 PM CST: "What is the black rectangle at bottom?" It is the backdrop of the yellow "Last time the game closed" note; the words moved up off the note's own see-through tap button and left the box behind; box, words and tap area now stay together, and the box is sized to its words. Seen in build 3535; SaveMenu.DrawCrashLine | B1554, B233 |
