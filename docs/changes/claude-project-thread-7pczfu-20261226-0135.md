## backlog: Open

| B1542 | The TV Tower and the Observation Tower look clearly different, and neither looks like the Seattle Space Needle | in progress (thread "Let players climb the observation tower") | User → coordinator | 2026-12-25 | User (7:30 PM CST): "TV tower looks the same as the observation tower", then "Neither should look like Seattle Space Needle". Plan (thread's reading): a red and white steel lattice mast for the TV Tower and a fluted stone tower for the Observation Tower. | B1520 |
| B1543 | Diving from the sea reaches the sea city only after you have found it through the Mossy Cave | in progress (thread "Add scuba gear for deep sea diving") | User → coordinator | 2026-12-25 | User (7:21 PM CST): "If you find sea city from mossy cave, diving from the sea takes you to sea city / But if diving before finding sea city from mossy cave, then sea city isn’t there yet". | B1524, B109 |
| B1544 | In progress page: long text blocks become sub-bullets | built (page updated 7:25 PM CST), awaiting your check | User → coordinator | 2026-12-25 | User (7:25 PM CST), with a screenshot: "Text block should be sub bullets". "Done today" lists each merged item as its own bullet. Same wish as for the README and the World map page. | B1476 |
| B1473 | The Memory panel's Close button does nothing on Android (build 2559) | done: confirmed live by the user, Dec 25 ("Close buttons are working as expected", build 2789): while a panel's list is drawn, Unity reports a press outside that list as "ignore", and the panel-hiding code took that for a new pass and forgot the panel, so its own Close (Memory, Tasks, Bag, farm stand) was hidden from the tap; it now reads the real kind of pass, and a tap also follows what the last drawn frame showed (PR 1119); the HUD check taps Close on Memory, Tasks, the Bag and the farm stand and fails the build if one stays open | User → coordinator | 2026-12-25 | User: "Build 2559 apk memory close button doesn't work now", "Wasn't over the android bar", "iPhone memory close still doesn't work / Latest ipa" (build 2663), "fix for close on Bag page still coming?", "farm stand, too?" |

## decisions: World map and places

- **Dec 25, 7:21 PM:** Diving from the sea takes you to the sea city once you have found it through the Mossy Cave; before that, it isn't there for divers (B1543).
- **Dec 25, 7:30 PM:** The TV Tower and the Observation Tower look clearly different from each other, and neither looks like the Seattle Space Needle (B1542).

## decisions: How the user wants the work run

- **Dec 25, 7:25 PM:** The In progress page uses sub-bullets, never blocks of text (B1544).
