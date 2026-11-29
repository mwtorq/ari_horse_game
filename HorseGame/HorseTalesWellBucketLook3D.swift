import SceneKit
import UIKit

/// Soft HT well bucket accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesWellBucketLook3D {

    static func applyAll(on root: SCNNode) {
        addBucket(on: root)
        addRope(on: root)
        addWinch(on: root)
        addHandle(on: root)
        addWater(on: root)
        addHook(on: root)
        addFrame(on: root)
        addPulley(on: root)
        addSplash(on: root)
        addPath(on: root)
        addBase(on: root)
        addShadow(on: root)
        polishWellBucketMaterials(on: root)
    }

    private static func addBucket(on root: SCNNode) {
        if root.childNode(withName: "htWellBuck", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWellBuck"
        let p = WorldCoords3D.place(.well)
        let b = GeometryKit3D.wellBucketBody()
        b.position = SCNVector3(p.x + 0.8, 0.4, p.z + 0.5)
        group.addChildNode(b); root.addChildNode(group)
    }

    private static func addRope(on root: SCNNode) {
        if root.childNode(withName: "htWellRope", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWellRope"
        let p = WorldCoords3D.place(.well)
        let r = GeometryKit3D.wellBucketRope()
        r.position = SCNVector3(p.x + 0.8, 1.2, p.z + 0.5)
        group.addChildNode(r); root.addChildNode(group)
    }

    private static func addWinch(on root: SCNNode) {
        if root.childNode(withName: "htWellWinch", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWellWinch"
        let p = WorldCoords3D.place(.well)
        let w = GeometryKit3D.wellBucketWinch()
        w.position = SCNVector3(p.x + 0.8, 1.8, p.z + 0.5)
        group.addChildNode(w); root.addChildNode(group)
    }

    private static func addHandle(on root: SCNNode) {
        if root.childNode(withName: "htWellHandle", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWellHandle"
        let p = WorldCoords3D.place(.well)
        let h = GeometryKit3D.wellBucketHandle()
        h.position = SCNVector3(p.x + 1.1, 1.8, p.z + 0.5)
        group.addChildNode(h); root.addChildNode(group)
    }

    private static func addWater(on root: SCNNode) {
        if root.childNode(withName: "htWellWater", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWellWater"
        let p = WorldCoords3D.place(.well)
        let w = GeometryKit3D.wellBucketWater()
        w.position = SCNVector3(p.x + 0.8, 0.55, p.z + 0.5)
        group.addChildNode(w); root.addChildNode(group)
    }

    private static func addHook(on root: SCNNode) {
        if root.childNode(withName: "htWellHook", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWellHook"
        let p = WorldCoords3D.place(.well)
        let h = GeometryKit3D.wellBucketHook()
        h.position = SCNVector3(p.x + 0.8, 0.75, p.z + 0.5)
        group.addChildNode(h); root.addChildNode(group)
    }

    private static func addFrame(on root: SCNNode) {
        if root.childNode(withName: "htWellFrame", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWellFrame"
        let p = WorldCoords3D.place(.well)
        let f = GeometryKit3D.wellBucketFrame()
        f.position = SCNVector3(p.x + 0.8, 0, p.z + 0.5)
        group.addChildNode(f); root.addChildNode(group)
    }

    private static func addPulley(on root: SCNNode) {
        if root.childNode(withName: "htWellPulley", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWellPulley"
        let p = WorldCoords3D.place(.well)
        let pul = GeometryKit3D.wellBucketPulley()
        pul.position = SCNVector3(p.x + 0.8, 2.0, p.z + 0.5)
        group.addChildNode(pul); root.addChildNode(group)
    }

    private static func addSplash(on root: SCNNode) {
        if root.childNode(withName: "htWellSplash", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWellSplash"
        let p = WorldCoords3D.place(.well)
        for i in 0..<3 {
            let s = GeometryKit3D.wellBucketSplash(index: i)
            s.position = SCNVector3(p.x + 0.6 + Float(i) * 0.15, 0.08, p.z + 0.7)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addPath(on root: SCNNode) {
        if root.childNode(withName: "htWellPath", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWellPath"
        let p = WorldCoords3D.place(.well)
        for i in 0..<3 {
            let s = GeometryKit3D.wellBucketPath(index: i)
            s.position = SCNVector3(p.x + 0.3 + Float(i) * 0.4, 0, p.z + 1.1)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addBase(on root: SCNNode) {
        if root.childNode(withName: "htWellBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWellBase"
        let p = WorldCoords3D.place(.well)
        let b = GeometryKit3D.wellBucketBase()
        b.position = SCNVector3(p.x + 0.8, 0, p.z + 0.5)
        group.addChildNode(b); root.addChildNode(group)
    }

    private static func addShadow(on root: SCNNode) {
        if root.childNode(withName: "htWellShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWellShadow"
        let p = WorldCoords3D.place(.well)
        let s = GeometryKit3D.wellBucketShadow()
        s.position = SCNVector3(p.x + 0.8, 0.01, p.z + 0.5)
        group.addChildNode(s); root.addChildNode(group)
    }

    private static func polishWellBucketMaterials(on root: SCNNode) {
        let prefixes = ["htWell"]
        root.enumerateChildNodes { node, _ in
            guard let n = node.name, prefixes.contains(where: { n.hasPrefix($0) }) else { return }
            node.geometry?.materials.forEach { mat in
                mat.lightingModel = .physicallyBased
                if mat.roughness.contents == nil { mat.roughness.contents = 0.75 }
                mat.metalness.contents = 0.15
            }
        }
    }
}
