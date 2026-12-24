## backlog: Open

| B1125 | Android Library cache smaller (without Library/Bee and Library/Il2cppBuildCache; key v2) and main saves it only when it has none, so the ongoing Android cache stops being evicted by GitHub's 10 GB limit (ongoing run 51675209877 found none 20 min after a 6.7 GB save) | Builds | Built, PR |

## decisions: Builds, CI and repository

- Dec 24, 5:15 PM CST (B1125): The Android Library cache leaves out Library/Bee and Library/Il2cppBuildCache, and main saves its own only when it has none; if eviction goes on, main's Android save is dropped (coordinator's pick).
