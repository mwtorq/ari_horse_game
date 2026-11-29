import SceneKit
import UIKit

/// Soft HT CattailReed accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesCattailReedLook3D {

    static func applyAll(on root: SCNNode) {
        addCattailStems(on: root)
        addCattailHeads(on: root)
        addCattailLeaves(on: root)
        addCattailWater(on: root)
        addCattailMud(on: root)
        addCattailFrog(on: root)
        addCattailDragonfly(on: root)
        addCattailLily(on: root)
        addCattailRocks(on: root)
        addCattailSeeds(on: root)
        addCattailBase(on: root)
        addCattailShadow(on: root)
        polishCattailReedMaterials(on: root)
    }

    private static func addCattailStems(on root: SCNNode) {
        if root.childNode(withName: "htCattailStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCattailStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let s = GeometryKit3D.cattailReedStem(index: i)
            s.position = SCNVector3(p.x + Float(i) * 0.2 - 0.7, 0.45, p.z + 1.5 + Float(i % 3) * 0.1)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addCattailHeads(on root: SCNNode) {
        if root.childNode(withName: "htCattailHeads", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCattailHeads"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let h = GeometryKit3D.cattailReedHead(index: i)
            h.position = SCNVector3(p.x + Float(i) * 0.2 - 0.7, 0.95, p.z + 1.5 + Float(i % 3) * 0.1)
            group.addChildNode(h)
        }
        root.addChildNode(group)
    }

    private static func addCattailLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCattailLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCattailLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<6 {
            let l = GeometryKit3D.cattailReedLeaf(index: i)
            l.position = SCNVector3(p.x + Float(i) * 0.25 - 0.6, 0.4, p.z + 1.55)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }

    private static func addCattailWater(on root: SCNNode) {
        if root.childNode(withName: "htCattailWater", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCattailWater"
        let p = WorldCoords3D.place(.wildMeadow)
        let w = GeometryKit3D.cattailReedWater()
        w.position = SCNVector3(p.x, 0.05, p.z + 1.8)
        group.addChildNode(w)
        root.addChildNode(group)
    }

    private static func addCattailMud(on root: SCNNode) {
        if root.childNode(withName: "htCattailMud", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCattailMud"
        let p = WorldCoords3D.place(.wildMeadow)
        let m = GeometryKit3D.cattailReedMud()
        m.position = SCNVector3(p.x, 0.03, p.z + 1.3)
        group.addChildNode(m)
        root.addChildNode(group)
    }

    private static func addCattailFrog(on root: SCNNode) {
        if root.childNode(withName: "htCattailFrog", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCattailFrog"
        let p = WorldCoords3D.place(.wildMeadow)
        let f = GeometryKit3D.cattailReedFrog()
        f.position = SCNVector3(p.x + 0.4, 0.12, p.z + 1.7)
        group.addChildNode(f)
        root.addChildNode(group)
    }

    private static func addCattailDragonfly(on root: SCNNode) {
        if root.childNode(withName: "htCattailDragonfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCattailDragonfly"
        let p = WorldCoords3D.place(.wildMeadow)
        let d = GeometryKit3D.cattailReedDragonfly()
        d.position = SCNVector3(p.x - 0.2, 0.8, p.z + 1.6)
        group.addChildNode(d)
        root.addChildNode(group)
    }

    private static func addCattailLily(on root: SCNNode) {
        if root.childNode(withName: "htCattailLily", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCattailLily"
        let p = WorldCoords3D.place(.wildMeadow)
        let l = GeometryKit3D.cattailReedLily()
        l.position = SCNVector3(p.x - 0.5, 0.08, p.z + 1.9)
        group.addChildNode(l)
        root.addChildNode(group)
    }

    private static func addCattailRocks(on root: SCNNode) {
        if root.childNode(withName: "htCattailRocks", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCattailRocks"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let r = GeometryKit3D.cattailReedRock(index: i)
            r.position = SCNVector3(p.x + Float(i) * 0.4 - 0.4, 0.06, p.z + 1.25)
            group.addChildNode(r)
        }
        root.addChildNode(group)
    }

    private static func addCattailSeeds(on root: SCNNode) {
        if root.childNode(withName: "htCattailSeeds", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCattailSeeds"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let s = GeometryKit3D.cattailReedSeed()
            s.position = SCNVector3(p.x + Float(i) * 0.1 - 0.15, 1.1, p.z + 1.55)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addCattailBase(on root: SCNNode) {
        if root.childNode(withName: "htCattailBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCattailBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let b = GeometryKit3D.cattailReedBase()
        b.position = SCNVector3(p.x, 0.01, p.z + 1.6)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addCattailShadow(on root: SCNNode) {
        if root.childNode(withName: "htCattailShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCattailShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let sh = GeometryKit3D.cattailReedShadow()
        sh.position = SCNVector3(p.x, 0.005, p.z + 1.6)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishCattailReedMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
