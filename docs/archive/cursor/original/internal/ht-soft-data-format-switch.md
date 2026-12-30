# Soft densify htart shard

## Layout (stream `htart`)

- **Parts:** `HorseGame/DensifyData/soft_tips.htart.pNN.json` (plain UTF-8 JSON arrays)
- Cap: each part **≤ 40_000_000 bytes** (decimal 40 MB). Roll to next `pNN` when full.
- Store mirror: `internal/densify-shards/htart/`
- **Clamps (runaway safety):** scale ∈ [0.01, 20]; position |x|,|y|,|z| ≤ 500; font ≤ 200; tracking ≤ 50.
- **Material:** every part node must include `rgba` + `roughness` (enforced in `/tmp/ht_soft_data_gen.py`).

## Status

- Tips **85188** across `p01`–`p06` (all ≤40 MB)
- Clamp scan: tips=85188 scale_fixed=0 pos_fixed=0 font_fixed=0 tracking_fixed=0 material_fixed=0
- ZERO push
