# B10 post-merge playbook

Run when #34 and/or #37 merge (or the user says merge landed).

1. **Identify what merged**
   - #37 into #36 branch → fat opening+3D still on graphics PR tip
   - #34 into `main` → opening on SpriteKit main (thin IPA unless Models also on main)

2. **IPA**
   - Prefer fat confirm path: keep `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/media/horse-game-b10-opening-sidestore.ipa` current from the branch the user will install.
   - If merge produces a new green SideStore run with Models/, re-download and replace B10-named files only.
   - Never overwrite `horse-game-latest-sidestore.ipa` unless the user asks (owned by #36/B17).

3. **Docs**
   - Update `docs/request-backlog.md` B10 status → awaiting SideStore confirm (or Done after the user OK).
   - Update `docs/ios-parity-gaps.md` P03 when the user confirms.
   - Note in `internal/b10-merge-ready-status.md`.

4. **Confirm ask (via coordinator)**
   - Install B10 IPA → New profile → interactive NYC/Mom/photos/drive (not text dump) → arrive ranch.
   - On the user OK: move B10 Done + AHG-42 Done.

5. **Do not** expand into #36 graphics ownership.
