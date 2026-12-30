# Backlog rebuild coverage note

Rebuild of `docs/request-backlog.md` (2026-11-27, America/Chicago). Docs/store only — no game code / PRs.

## the user process mandates captured in backlog header

- Every revision must keep the **entire** [game-design-42](../docs/game-design-42.md) checklist in mind (**not vignette-only**).
- **request-backlog.md is mandatory context for every revision alongside game-design-42.**

## Transcripts scanned (batch-fetch-details)

| Agent ID | Name | Total msgs | User-role msgs | Approx. non-CI “real” user msgs |
|----------|------|------------|----------------|----------------------------------|
| bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8 | Ari Horse game (orchestrator) | 4385 | 906 | ~595 non-CI (the user + coordinator mix) |
| bc-93542873-8f05-56a1-8f43-c3ead97e1fb9 | Playable 3D horse game | 8058 | 267 | ~245 |
| bc-bdadddfd-a1e9-5a4a-ac66-8bf45392d5f6 | Town unlock discovery travel | 7836 | 259 | ~239 |
| bc-3b3afb56-5654-5308-8f74-562601c4e219 | Stall auto care machine | 6559 | 203 | ~193 |
| bc-e7d7857a-fff2-5d0b-a8ae-b09c9128d3f2 | iOS graphics engine | 3387 | 95 | ~38 |
| bc-4bf980ce-08f5-52c7-8b70-e0270ae574b3 | iOS immersive 3D | 4096 | 50 | ~32 design/reject (rest CI) |
| bc-9bd7de00-652f-5a7e-a1ed-38fbc6cdc630 | Horse Tales art style | 448 | 32 | ~32 |
| bc-ba3fe518-bc70-5b8d-8026-83a31b2cada8 | Character horse concepts | 424 | 30 | ~30 |
| bc-e578550f-ac93-5540-a1d6-a721af9da823 | Central accounts profiles DB | 1055 | 37 | ~29 |
| bc-959b6a72-75a2-579b-ae8f-fb703e20ee64 | iOS distribution overhaul | 1610 | 64 | ~21 |
| bc-c5e0c2a0-e480-5d39-a474-b201d0bf828c | Concept art gallery | 207 | 19 | ~19 |
| bc-c8bf3f08-80ca-56e6-8259-380a63a5db09 | IPA CI setup | 298 | 13 | ~13 |
| bc-818d8e36-76d5-5e5e-85be-6aa80d0605ae | Realistic concept art | 200 | 3 | ~2 |
| bc-38cddcc0-bbc9-56a2-9787-80cfffb27e28 | iOS opening sequence | 170 | 3 | 1 request (+2 CI) |
| bc-f1cb7f34-c334-5735-972b-aedffb02da5e | CI build failures | 128 | 2 | 1 request (+1 CI) |
| bc-a8ab322a-d366-5344-9e1c-69bfb1a3c984 | Shoes options removal | 55 | 1 | 1 |
| bc-f7f66bc9-5aa2-5607-b29f-69620d4751f8 | SideStore IPA download | 43 | 1 | 1 |

**Agents scanned with transcripts: 17 web workers + orchestrator.**  
Environment list-cloud-agents: **62** total (18 web / 44 internal judges). Internal visual-audit agents were **not** fully transcript-mined (no the user design dictation expected); web agents that receive user design/bug messages were prioritized.

Approximate the user/orchestrator short human messages extracted: **~205** under 600 chars; Playable 3D keyworded request candidates: **~222**.

## Store docs merged

- `docs/request-backlog.md` (prior B1–B10, D1–D7)
- `docs/game-design-42.md` (pointer only — not duplicated as 42 Open rows)
- `preferences.md`
- `internal/web-3d-game-feature-list.md`
- `internal/emerald-pasture-deep-systems.md`
- `internal/character-appearance-spec-3d.md`
- `docs/ios-parity-gaps.md` (parity context)
- Tracker AHG-1…AHG-44 titles/status

`notes.migrated`: **not present** in store.

## Follow-up merge (subagent inventories)

After initial write, merged gaps from:
- [Mine Playable 3D requests](bc-ac66258f-7309-5004-9486-1011d32d4569) → `/tmp/cursor/backlog-extract/playable3d-requests.md` (69 items) → added **B70–B91**
- [Mine iOS 3D user requests](bc-d2e307b5-9302-5fca-8437-039035cfaca2) → `/tmp/cursor/backlog-extract/ios-workers-requests.md` (61 + 26 graphics complaints) → added **B92–B94**
- [Mine orchestrator user requests](bc-38c2746a-c790-539e-858e-f990656ca713) → `/tmp/cursor/backlog-extract/orchestrator-requests.md` (134 items) → added **B95–B105** (phone beat, boots heel, Schleich→HT, MFA/SMTP/Resend, PR#32 conflicts, fantasy scope, gallery friction, boy hair, this rebuild). Most of the 134 were already present as B1–B94 or game-design-42 pointer rows; 42-list items intentionally not exploded into Open B-rows.

## ID accounting

| | Count |
|--|------:|
| Prior backlog IDs (B1–B10 + D1–D7) | 17 |
| Highest new B-id | **B105** |
| New B-ids after all merges | B11–B38, B40–B105 (B39 unused) |
| Open / standing | B9, B11–B17, B38 |
| Awaiting live confirm | B1–B3, B10, B18 |

Exact prior file had **10 B-rows + 7 D-rows**. Rebuilt file retains those stable IDs and continues numbering from **B11**.

## Gaps / could not fully recover

1. **Internal-only agents (44)** — not scanned for user text; unlikely to hold unique the user dictation beyond orchestrator relays.
2. **Orchestrator “user” role includes coordinator/system noise** — the user lines recovered via short-message + keyword filters; a few ultra-long early feature paragraphs may still be under-quoted (42-list is in game-design-42.md).
3. **Exact calendar timestamps** for many Playable 3D bugs — dates approximate from transcript context (mostly 2026-11-25/26).
4. **Live web publish history** — many “publish/rebublish” ops recorded as process, not separate permanent Open bugs.
5. **AHG-11** still For Review (art OK) — kept as B38 awaiting confirm.
6. Subagent inventory drafts (`orchestrator-requests.md` etc.) may still be running; this coverage + backlog were authored from direct transcript extracts so delivery was not blocked.

## Repeated themes explicitly preserved

Gates hinged · no Minecraft · no pond-green ground · vast world not vignette · SideStore IPA · Ride and Rescue not pink · Horse Tales · 3D from beginning · full game-design-42 every revision · request-backlog mandatory every revision · no idle · no web publish · 100% iOS parity · gaits/hair/barn-door confirms (B1–B3).

## World map + mer-horse addition (2026-11-27)

After the B105 rebuild, the user’s world-map sketch + mer-horse rules were filed as Open **B106–B112** (layout, racetrack, scuba at Mark’s, mer-horses/kelp, treat-shop gating, cave → underwater, underwater NPCs). Canonical spec: [docs/world-map-guide.md](../docs/world-map-guide.md); sketch: `media/concept-art/world-map-guide.jpg`. Pointers added in game-design-42.md + preferences.md. Docs/store only — no game code. Detail: [world-map-mer-horse-docs.md](./world-map-mer-horse-docs.md).
