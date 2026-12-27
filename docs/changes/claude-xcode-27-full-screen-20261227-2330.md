## backlog: Open

| B1798 | Test the game with Xcode 27 and the iOS 27 and iPadOS 27 SDK | built, awaiting your check on the iPad and iPhone: test build 1 (run 52183876144) compiled with Xcode 27.1 and no code changes | User → coordinator | 2026-12-27 | User (4:20 PM CST): "are we upgraded to  iOS 27 & iPadOS 27 SDK (via Xcode 27)?", "reqd apr 2027"; (4:24 PM CST) "yes" to one separate test build. The game builds with Xcode 26.3 and the iOS 26.2 SDK today. Apple's April 2027 rule covers App Store and TestFlight uploads, not SideStore or Firebase builds. The test repackages build 3592's game with Xcode 27.1, has its own download and emails no one. iPhone: "iphone seems to be good" (5:09 PM). iPad: "ipad opened in a shrunk window, but I maximized it - reopening was maximized" (5:16 PM). The game now asks iPadOS for the whole screen as it opens, and fits its picture again when the window changes size. To check: the game opens, fills the screen both ways up, and buttons respond where tapped. If it passes, the normal builds switch in the next game PR. | B1787 |

## decisions: Platform, engine and distribution

- **Dec 27, 4:24 PM:** "yes" to a separate test build with Xcode 27 and the iOS 27 and iPadOS 27 SDK ("reqd apr 2027"); the normal downloads stay on Xcode 26.3 until the test is judged (B1798).
