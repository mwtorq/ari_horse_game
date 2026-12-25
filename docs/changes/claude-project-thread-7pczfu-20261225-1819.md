## backlog: Open

| B1473 | The Memory panel's Close button does nothing (seen on Android build 2559; shared code, so iPhone and iPad too) | open (font, buttons and speech bubbles thread) | User → coordinator | 2026-12-25 | User: "Build 2559 apk memory close button doesn't work now". The first guess (the button under the Android Back/Home bar, B1459) was wrong: the user says "Wasn't over the android bar" (photo). Likely cause: a hidden scroll bar on the Memory list that appears and disappears every frame and drops the tap. User: "Are we sure the memory close is only android?": no, the cause is in shared code, so the fix covers both. | B1448, B1459 |

## backlog: Standing rules and bans

| B1474 | The In progress page keeps the same look as the Design decisions page | standing rule | User → coordinator | 2026-12-25 | User: "Why did the look of in progress change?", "Look was similar to design doc" (after the page was rebuilt in a new layout when its source file was lost). The page uses the same green header band, cream background and Libre Franklin font, and is refreshed with every update (user: "In progress hasn't updated since 452am?? Rule violation!"). | B1409, B650 |

## decisions: How the user wants the work run

- **Dec 25, 12:12 PM (B1474):** the In progress page keeps the same look as the Design decisions page (green header band, cream background, Libre Franklin), and is refreshed with every update.
