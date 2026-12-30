````markdown
---
cursor:
  subagentId: "bc-f028753e-1dd2-57ec-a593-e7efaaa2aa51"
---

# Soft densify DATA batch pattern (from transcript bc-a259c708)

Source: `/tmp/cursor/cloud-agent-transcripts/2026-11-29T18-32-46Z-56d7/bc-a259c708-2fe4-5203-b7c0-6cae28561982/transcript.json` (keyword windows only).

## 1. soft_names / ≥250 tip pattern

Generator: `/tmp/ht_soft_data_gen.py`. Names = `Soft{Stem}Keep` + each of 32 `FULL_SUFS` via `free_stem_names`, then `names[:256]` into `run_batch`.

```python
FULL_SUFS = [  # 32 suffixes
    "GoldBarnMossCrest", "SilverBarnMossCrest",
    "BronzeBarnMossCrest", "BlueBarnMossCrest",
    "RedBarnMossCrest", "GreenBarnMossCrest",
    "HookBarnMossCrest", "BagBarnMossCrest",
    "BrushMossCrest", "ClothMossCrest",
    "SprayMossCrest", "LabelMossCrest",
    "TagBarnMossCrest", "SizeBarnMossCrest",
    "FitBarnMossCrest", "ShelfBarnMossCrest",
    "PegBarnMossCrest", "SignBarnMossCrest",
    "ClockBarnMossCrest", "HangerMossCrest",
    "WashBarnMossCrest", "DryBarnMossCrest",
    "CaseBarnMossCrest", "LoopBarnMossCrest",
    "RingBarnMossCrest", "BarBarnMossCrest",
    "MountBarnMossCrest", "FrameBarnMossCrest",
    "ClipBarnMossCrest", "PinBarnMossCrest",
    "TrayBarnMossCrest", "StandBarnMossCrest",
]

def free_stem_names(stems: list[str]) -> list[str]:
    known = existing_ids()
    out: list[str] = []
    for stem in stems:
        for suf in FULL_SUFS:
            name = stem + suf
            tid = tip_id(name)
            if tid in known or name in known:
                continue
            if (HG / f"HorseTales{name}Look3D.swift").exists():
                continue
            out.append(name)
    return out
```

Call site (8 stems × 32 sufs = 256):

```python
for stems in wave:
    names = dgen.free_stem_names(stems)
    assert len(names) >= 250, (stems[0], len(names))
    dgen.run_batch(batch, names[:256])  # soft_names arg
    batch += 1
```

`tip_id`: strip leading `"Soft"`. `MIN_TIPS_PER_BATCH = 250`.

## 2. Stems after EyeStationKeep / KneePadKeep

**KneePadKeep** closed committed wave **6163–6168** (shop PPE / rags group ends `SoftKneePadKeep`).

Next planned wave started at **batch = 6169**:

1. `SoftFirstAidKeep` … `SoftEyeStationKeep` ← tip file ends here (`EyeStationKeepStandBarnMossCrest`, 32708 tips)
2. **Next themes (unused in that wave):** LockOut/TagOut/WarningSign/FloorMark/AntiFatigue/ShopVac/DustCollector/AirFilter
3. CeilingFan/ShopHeater/Dehumidifier/Hygrometer/Thermostat/PowerStrip/ExtensionCord/GFCI
4. CircuitBreaker/Fuse/WireNut/JunctionBox/Romex/Conduit/FishTape/VoltageTester
5. Multimeter/ClampMeter/Continuity/OutletTester/NonContact/WireTracer/ToneProbe/LabelMaker
6. CableTie/Velcro/HeatShrink/ElectricalTape/DuctTape/PackingTape/MaskingTapeShop/Kapton

## 3. Silent self-arm timers

MCP `subscribe_timer` results (args body often omitted from transcript; prompt recovered from fired `system_notification`):

- `name`: `ht-local-htart-json-{batch}` (earlier: `ht-local-htart-gz-{n}`, `ht-local-soft-data-6037`)
- `delaySeconds`: **75**
- `once`: **true**

Silent prompt (gz era, dominant fired text):

```
NO IDLE. Resume LOCAL Soft densify stream htart silently. Write ONLY HorseGame/DensifyData/soft_tips.htart.json.gz. BATCH ≥ 250 tips/commit. ZERO git push. Do NOT message user or coordinator with per-batch progress — only if blocked, format/rules change, or asked. Re-arm 60–90s local htart gz-only silent timer. Leave continuous local densify in-progress.
```

Late arming used names like `ht-local-htart-json-6168` (thinking: “plain JSON + store sync”); fired notifications still often showed stale **gz** prompts.

## 4. Unused Keep-stem nouns

No separate global inventory file found in transcript. Practical unused list = remaining groups **2–6** of the 6169 wave (above), after EyeStation.

## 5. Next batch number

- Last **committed** densify batch message: **batch6168** (`SoftRagsKeep`…`SoftKneePadKeepStand`)
- Tip data already includes +256 ending at **EyeStationKeepStand** (6169 group 1) but no `batch6169` commit in later `git log`
- Next `run_batch` number for remaining stems: **6170** (LockOutKeep group); if treating 6169 as never committed, still skip EyeStation stems via `free_stem_names` / known ids
````
