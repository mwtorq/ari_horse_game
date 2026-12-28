## backlog: Open
| B1866 | Android builds go to Firebase too | built, awaiting your check: needs the Android app added in Firebase and its App ID saved as the secret FIREBASE_ANDROID_APP_ID | User → coordinator | 2026-12-28 | User (3:54 PM CST): "can Android APK be added to Firebase?" Every `ongoing` APK also goes to Firebase, to the owner's own group; testers get it, with an email, only when a pull request in the build has the `notify testers` label. The iPhone and Android jobs share one upload script. The APK on GitHub stays. | B1787, B1790, B1845 |
## decisions: Builds, CI and repository
- **Dec 28, 3:54 PM (B1866):** "can Android APK be added to Firebase?": yes, every `ongoing` APK goes to Firebase under the same rules as the iPhone version, beside the GitHub download.
