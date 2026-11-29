import SceneKit
import UIKit

/// Soft HT IvyWall accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesIvyWallLook3D {

    static func applyAll(on root: SCNNode) {
        addIvyPanel(on: root)
        addIvyVines(on: root)
        addIvyLeaves(on: root)
        addIvyBlooms(on: root)
        addIvyTrellis(on: root)
        addIvyPots(on: root)
        addIvyMoss(on: root)
        addIvyStones(on: root)
        addIvyTwine(on: root)
        addIvyCloth(on: root)
        addIvyBase(on: root)
        addIvyShadow(on: root)
        polishIvyWallMaterials(on: root)
    }

    private static func addIvyPanel(on root: SCNNode) {
        if root.childNode(withName: "htIvyPanel", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIvyPanel"
        let p = WorldCoords3D.place(.house)
        let w = GeometryKit3D.ivyWallPanel()
        w.position = SCNVector3(p.x + 1.2, 0.6, p.z - 0.5)
        group.addChildNode(w)
        root.addChildNode(group)
    }

    private static func addIvyVines(on root: SCNNode) {
        if root.childNode(withName: "htIvyVines", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIvyVines"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let v = GeometryKit3D.ivyWallVine(index: i)
            v.position = SCNVector3(p.x + 0.9 + Float(i) * 0.15, 0.5, p.z - 0.42)
            group.addChildNode(v)
        }
        root.addChildNode(group)
    }

    private static func addIvyLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIvyLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIvyLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let l = GeometryKit3D.ivyWallLeaf(index: i)
            l.position = SCNVector3(p.x + 0.85 + Float(i % 4) * 0.18, 0.3 + Float(i / 4) * 0.5, p.z - 0.4)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }

    private static func addIvyBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIvyBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIvyBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let b = GeometryKit3D.ivyWallBloom(index: i)
            b.position = SCNVector3(p.x + 1.0 + Float(i) * 0.15, 0.8, p.z - 0.38)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }

    private static func addIvyTrellis(on root: SCNNode) {
        if root.childNode(withName: "htIvyTrellis", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIvyTrellis"
        let p = WorldCoords3D.place(.house)
        let t = GeometryKit3D.ivyWallTrellis()
        t.position = SCNVector3(p.x + 1.2, 0.0, p.z - 0.45)
        group.addChildNode(t)
        root.addChildNode(group)
    }

    private static func addIvyPots(on root: SCNNode) {
        if root.childNode(withName: "htIvyPots", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIvyPots"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let pot = GeometryKit3D.ivyWallPot(index: i)
            pot.position = SCNVector3(p.x + 0.9 + Float(i) * 0.5, 0.1, p.z - 0.35)
            group.addChildNode(pot)
        }
        root.addChildNode(group)
    }

    private static func addIvyMoss(on root: SCNNode) {
        if root.childNode(withName: "htIvyMoss", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIvyMoss"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let m = GeometryKit3D.ivyWallMoss(index: i)
            m.position = SCNVector3(p.x + 0.95 + Float(i) * 0.15, 0.15, p.z - 0.42)
            group.addChildNode(m)
        }
        root.addChildNode(group)
    }

    private static func addIvyStones(on root: SCNNode) {
        if root.childNode(withName: "htIvyStones", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIvyStones"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let s = GeometryKit3D.ivyWallStone(index: i)
            s.position = SCNVector3(p.x + 0.95 + Float(i) * 0.2, 0.06, p.z - 0.3)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addIvyTwine(on root: SCNNode) {
        if root.childNode(withName: "htIvyTwine", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIvyTwine"
        let p = WorldCoords3D.place(.house)
        let t = GeometryKit3D.ivyWallTwine()
        t.position = SCNVector3(p.x + 1.1, 0.7, p.z - 0.4)
        group.addChildNode(t)
        root.addChildNode(group)
    }

    private static func addIvyCloth(on root: SCNNode) {
        if root.childNode(withName: "htIvyCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIvyCloth"
        let p = WorldCoords3D.place(.house)
        let c = GeometryKit3D.ivyWallCloth()
        c.position = SCNVector3(p.x + 1.2, 0.04, p.z - 0.35)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addIvyBase(on root: SCNNode) {
        if root.childNode(withName: "htIvyBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIvyBase"
        let p = WorldCoords3D.place(.house)
        let b = GeometryKit3D.ivyWallBase()
        b.position = SCNVector3(p.x + 1.2, 0.01, p.z - 0.45)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addIvyShadow(on root: SCNNode) {
        if root.childNode(withName: "htIvyShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIvyShadow"
        let p = WorldCoords3D.place(.house)
        let sh = GeometryKit3D.ivyWallShadow()
        sh.position = SCNVector3(p.x + 1.2, 0.005, p.z - 0.45)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishIvyWallMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
