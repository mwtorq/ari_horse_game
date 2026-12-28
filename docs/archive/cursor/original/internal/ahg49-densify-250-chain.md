# AHG-49 densify — BATCH_SIZE=250+ self-chain

Worker: `bc-7b897bf7`. Continues [ahg49-world-map-densify.md](./ahg49-world-map-densify.md) on PR [#43](https://github.com/mwtorq/ari_horse_game/pull/43) branch `cursor/world-map-mer-densify-26a6`.

## Mandate

- Accumulate ≥250 tip edits locally before every commit+push
- One commit + one push per ≥250 tips; self-chain with no idle
- Preserve `WORLD_HALF=3600`, town `r:64`
- Keep backlog B106–B112 Open
- No IPA builds, no PR body rewrites, do not gate on CI

## Runner

- Script: `/cursor/stores/bc-9e7705bc-82f5-435d-9c29-81ef356d8cc8/internal/densify_batch.py`
- Loop: `/tmp/densify_selfchain.sh` (flock on `/tmp/densify_selfchain.lock`)
- tmux session: `densify-250`
- Log: `/tmp/densify_selfchain.log`

## Status (America/Chicago)

Started this worker ~8:59 PM CT (2026-11-28). Old ~30-tip worker stood down; killed any smaller local batch procs. Switched hard to BATCH_SIZE=250+.

**HARD STOP** (user kill sequence 2026-11-29T17:17Z). Ran `touch /tmp/densify_PAUSED; pkill densify_selfchain/batch/git push; tmux kill densify-250`. Confirmed THIS worker: no densify/push/helpers/tmux. DID NOT PUSH. If #43 still gets pushes, another actor is pushing.

Last remote from us: **BATCH_SIZE=250+ tips=5298370-5298619 count=250 SHA=bee5575b6**.
Local held (ahead 1): tips=5298620-5298869 SHA=8841739a5.

## Constraints held

- `WORLD_HALF=3600` in `layout.ts`
- Town hub `r:64` in `layout.ts`
- B106–B112 remain `open (in progress)` in store `docs/request-backlog.md`

**HARD STOP** (user: KILL ALL push/selfchain NOW. Disable push. Local later — ZERO push).
Confirmed: no densify/selfchain/local/push/tmux. Scripts stubbed. HALT+NO_PUSH+PAUSED. DID NOT PUSH.

Local HEAD held (ahead 18): tips=5302870-5303119 SHA=0e0e6cd04.

**LOCAL ONLY** (dual hard-stopped). densify_local pid 2616912. ZERO remote upload.
Latest: **BATCH_SIZE=250+ tips=5311120-5311369 count=250 SHA=b004b4f2b** (local only; ahead~51).

**DensifyData format** (the user): stopped TS/Swift emission. NEW batches append `HorseGame/DensifyData/{soft_tips.json.gz,ranch_washers.bin,manifest.json}` formatVersion=1.
First data batch: **BATCH_SIZE=250+ tips=5492120-5492369 count=250 SHA=c80afbeef** (local only). densify_local pid continues chaining. ZERO push.

**worldmap shards** (merge-safe): writes ONLY `soft_tips.worldmap.json.gz` + `ranch_washers.worldmap.bin`. Deleted shared soft_tips.json.gz / ranch_washers.bin / manifest.json.
First worldmap-only batch: **BATCH_SIZE=250+ tips=5510370-5510619 count=250 SHA=f3ac59ef2**. Loop chaining (e.g. 5510620-5510869 SHA=fe8783c45). ZERO push.
