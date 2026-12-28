````markdown
---
cursor:
  subagentId: "bc-f1cb7f34-c334-5735-972b-aedffb02da5e"
---

# #36 SideStore RED — tip `396d027`

**Run:** https://github.com/mwtorq/ari_horse_game/actions/runs/46115047730  
**Commit:** `396d027` — "Fix RanchSCNWorld CGFloat scale CI fail; thicken canopy"  
**Job:** iOS (SideStore IPA) — **ARCHIVE FAILED** exit 65

## Exact compile errors

```
HorseGame/RanchSCNWorld.swift:865:44: error: cannot convert value of type 'Double' to expected argument type 'Float'
HorseGame/RanchSCNWorld.swift:867:59: error: cannot convert value of type 'Double' to expected argument type 'Float'
```

(Previous `2af6795` CGFloat→Float at 292–293 appears fixed on this tip; new fail is Double→Float at 865/867 — canopy thicken.)

## Ops

No store IPA. #33/#40 untouched. Forward to immersive; patch only if they stall.

```swift
   855	    /// Place Models/tree + photo canopy lobes (thicken low-poly kit toward HT / world-map-render).
   856	    private static func addTree(to root: SCNNode, at p: SCNVector3, scale: Float, pine: Bool) {
   857	        if let proto = treePrototype {
   858	            let tree = proto.clone()
   859	            tree.name = "ranchTree"
   860	            let (bmin, bmax) = tree.boundingBox
   861	            let h = max(0.01, bmax.y - bmin.y)
   862	            let target: Float = pine ? 5.4 : 4.6
   863	            let s = (target / h) * scale
   864	            let yScale = pine ? 1.2 : 1.05
   865	            tree.scale = SCNVector3(s, s * yScale, s)
   866	            tree.eulerAngles.y = Float.random(in: 0...(2 * .pi))
   867	            tree.position = SCNVector3(p.x, -bmin.y * s * yScale, p.z)
   868	            skinTreeMaterials(tree, pine: pine)
   869	            tree.castsShadow = true
   870	            tree.enumerateChildNodes { n, _ in n.castsShadow = true }
   871	            root.addChildNode(tree)
   872	            // Volumetric photo canopy lobes on top of authored mesh (fills sparse kit silhouette)
   873	            addCanopyLobes(to: root, at: p, scale: scale, pine: pine, crownY: target * 0.62)
   874	            // Extra leaf-mesh clones slightly offset for density (same Models/tree foliage)
   875	            for k in 0..<3 {
```
````
