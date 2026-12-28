````markdown
---
cursor:
  subagentId: "bc-f1cb7f34-c334-5735-972b-aedffb02da5e"
---

# #36 SideStore RED — tip `2af6795`

**Run:** https://github.com/mwtorq/ari_horse_game/actions/runs/46114845453  
**Commit:** `2af6795` — "RanchSCNWorld: Models/tree + meadow_clump + photo turf"  
**Job:** iOS (SideStore IPA) — **ARCHIVE FAILED** exit 65  
**App Store job:** success (skip path)

## Exact compile errors

```
HorseGame/RanchSCNWorld.swift:292:13: error: cannot convert value of type 'CGFloat' to expected argument type 'Float'
HorseGame/RanchSCNWorld.swift:293:13: error: cannot convert value of type 'CGFloat' to expected argument type 'Float'
```

## Source context @ `2af6795` (lines ~275–310)

See immersive `RanchSCNWorld.swift` around the photo-turf / meadow carpet setup — args at 292–293 need `Float(...)` cast (or change param types to `CGFloat`).

Ops: no store IPA refresh. Patch only if immersive stalls. #33/#40 untouched.

```swift
   280	        // Every ~7th tuft is an authored meadow_clump mesh for HT volume
   281	        if Int.random(in: 0...6) == 0, clumpPrototype != nil {
   282	            addMeadowClump(to: root, at: p, scale: scale * 0.9)
   283	            return
   284	        }
   285	        let tuft = SCNNode()
   286	        tuft.position = p
   287	        let tints = [RanchPalette.meadow, RanchPalette.sage, RanchPalette.sageDeep, RanchPalette.ochre]
   288	        // Photo turf stamp (Models/turf grass_color) — not paint-only
   289	        let turfMat = Materials3D.grass()
   290	        turfMat.multiply.contents = tints[Int.random(in: 0..<tints.count)]
   291	        turfMat.diffuse.contentsTransform = SCNMatrix4MakeScale(
   292	            CGFloat(2.5 + Float.random(in: 0...2)),
   293	            CGFloat(2.5 + Float.random(in: 0...2)),
   294	            1
   295	        )
   296	        let w = CGFloat((0.85 + Float.random(in: 0...0.55)) * scale)
   297	        let h = CGFloat((0.7 + Float.random(in: 0...0.45)) * scale)
   298	        let carpet = SCNNode(geometry: SCNPlane(width: w, height: h))
   299	        carpet.geometry?.firstMaterial = turfMat
   300	        carpet.eulerAngles.x = -.pi / 2
   301	        carpet.eulerAngles.y = Float.random(in: 0...(2 * .pi))
   302	        carpet.position = SCNVector3(0, 0.018, 0)
   303	        tuft.addChildNode(carpet)
   304	        // Soft alpha clump overlay for blade silhouette
   305	        let clumpImg = TextureFactory3D.grassClump
```
````
