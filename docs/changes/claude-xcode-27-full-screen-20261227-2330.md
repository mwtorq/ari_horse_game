## backlog: Open

| B1798 | Test the game with Xcode 27 and the iOS 27 and iPadOS 27 SDK | built, PR 1385: normal iPhone and iPad builds use Xcode 27 | User → coordinator | 2026-12-27 | User (4:20 PM CST): "are we upgraded to  iOS 27 & iPadOS 27 SDK (via Xcode 27)?", "reqd apr 2027"; (4:24 PM CST) "yes" to one separate test build. The game builds with Xcode 26.3 and the iOS 26.2 SDK today. Apple's April 2027 rule covers App Store and TestFlight uploads, not SideStore or Firebase builds. The test repackages build 3592's game with Xcode 27.1, has its own download and emails no one. iPhone: "iphone seems to be good" (5:09 PM). iPad: "ipad opened in a shrunk window, but I maximized it - reopening was maximized" (5:16 PM). Asking iPadOS for a full-size window did not help ("still did not open maximized", 5:35 PM), so it is not in the game. The iPad was set to Windowed Apps; with Full Screen Apps, "now the ipad app opens full" (5:42 PM). The game now fits its picture again when its window changes size. | B1787 |

## decisions: Platform, engine and distribution

- **Dec 27, 4:24 PM:** "yes" to a separate test build with Xcode 27 and the iOS 27 and iPadOS 27 SDK ("reqd apr 2027"); the normal downloads stay on Xcode 26.3 until the test is judged (B1798).
- **Dec 27, 5:42 PM:** "yes, move to 27 now": the normal iPhone and iPad builds use Xcode 27 and the iOS 27 and iPadOS 27 SDK; this replaces staying on Xcode 26.3 (B1798).
