# Sim verify — tip `020f05fda7` / run 46307803199

Artifacts copied to `media/sim-preview/{opening,ranch,worldmap}.png` and `artifacts/sim-preview-020f05fda7/`.

| Scene | Result |
|-------|--------|
| worldmap | Pass — SceneKit 3D map, `Densify worldmap · 3500 tips` |
| ranch | Fail — white spikes remain; Soft tips mid-load; horse wing improved |
| opening | Partial — title card no longer overlaps; scene still near-white blowout |

Follow-up push `0102d257c6`: rebundle HT from store material rewrite + opening IBL/exposure cut.
