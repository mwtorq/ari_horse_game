## backlog: Open

| B1827 | Faster iPhone builds: about 38 to 45 minutes instead of about 52 | built, awaiting your check | User → coordinator | 2026-12-27 | User (11:06 PM CST): "Why has the duration of ipa build creeped up so much?". A typical build went from about 22 minutes on Dec 23 to about 52, mostly because the world is much bigger and every build rebuilds and checks all of it. User (11:11 PM CST), to the plan: "Mark this as a todo"; then (Dec 28, 10:07 AM CST): "Start these optimizations". Builds, downloads and main PRs thread. Plan: hand the project to the Mac sooner, reuse world pieces that did not change, and stop re-importing pictures that should be cached. Built: the import settings of unchanged pictures, models and sounds are kept between builds (iPhone, Android and Windows), 10,315 streamed world pieces share the files they have in common, and the Mac starts before the build saves its cache. The world and screen checks stay as they were. The savings are an estimate until two builds have run with it. | B610, B611, B612 |

## decisions: Builds, CI and repository

- ~~**Dec 27, 11:11 PM:** making the iPhone builds faster is a todo, not started until the user says go: "Mark this as a todo" (B1827).~~ Replaced Dec 28, 10:07 AM.
- **Dec 28, 10:07 AM:** "Start these optimizations": the three iPhone build speedups start now, and the world and screen checks stay as they are (B1827).
## decisions: How the user wants the work run

- **Dec 27, 9:23 PM to 9:25 PM:** "in progress outdated again!", "How do we ensure it happens?": the In progress page is no longer kept by hand from the project chat; it is rebuilt from the live pull requests, builds and threads on the same 10-minute sweep as Backlog and Design decisions, and an hourly task restarts the sweep if it stops ("yes").
