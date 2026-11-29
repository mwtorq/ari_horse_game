import SceneKit
import UIKit

/// Soft HT LilacBush accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesLilacBushLook3D {

    static func applyAll(on root: SCNNode) {
        addLilBlooms(on: root)
        addLilStems(on: root)
        addLilLeaves(on: root)
        addLilBees(on: root)
        addLilDew(on: root)
        addLilGrass(on: root)
        addLilButterfly(on: root)
        addLilStone(on: root)
        addLilSoil(on: root)
        addLilCloth(on: root)
        addLilBase(on: root)
        addLilShadow(on: root)
        polishLilacBushMaterials(on: root)
    }

    private static func addLilBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLilBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLilBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.lilacBushBloom(index: i)
            b.position = SCNVector3(p.x + 1.1 + Float(i % 4) * 0.12, 0.22, p.z + 0.4 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLilStems(on root: SCNNode) {
        if root.childNode(withName: "htLilStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLilStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let s = GeometryKit3D.lilacBushStem(index: i)
            s.position = SCNVector3(p.x + 1.1 + Float(i % 4) * 0.12, 0.1, p.z + 0.4 + Float(i / 4) * 0.12)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addLilLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLilLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLilLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.lilacBushLeaf(index: i)
            l.position = SCNVector3(p.x + 1.05 + Float(i) * 0.12, 0.08, p.z + 0.35000000000000003)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLilBees(on root: SCNNode) {
        if root.childNode(withName: "htLilBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLilBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.lilacBushBee(index: i)
            b.position = SCNVector3(p.x + 1.2000000000000002 + Float(i) * 0.12, 0.36, p.z + 0.5)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLilDew(on root: SCNNode) {
        if root.childNode(withName: "htLilDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLilDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.lilacBushDew(index: i)
            d.position = SCNVector3(p.x + 1.1500000000000001 + Float(i) * 0.08, 0.18, p.z + 0.45)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLilGrass(on root: SCNNode) {
        if root.childNode(withName: "htLilGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLilGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.lilacBushGrass(index: i)
            g.position = SCNVector3(p.x + 1.0 + Float(i) * 0.1, 0.1, p.z + 0.30000000000000004)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLilButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLilButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLilButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.lilacBushButterfly(index: i)
            b.position = SCNVector3(p.x + 1.25 + Float(i) * 0.2, 0.42, p.z + 0.55)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLilStone(on root: SCNNode) {
        if root.childNode(withName: "htLilStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLilStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let s = GeometryKit3D.lilacBushStone(index: i)
            s.position = SCNVector3(p.x + 0.9500000000000001 + Float(i) * 0.18, 0.05, p.z + 0.55)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addLilSoil(on root: SCNNode) {
        if root.childNode(withName: "htLilSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLilSoil"
        let p = WorldCoords3D.place(.orchard)
        let s = GeometryKit3D.lilacBushSoil()
        s.position = SCNVector3(p.x + 1.25, 0.03, p.z + 0.45)
        group.addChildNode(s)
        root.addChildNode(group)
    }
    private static func addLilCloth(on root: SCNNode) {
        if root.childNode(withName: "htLilCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLilCloth"
        let p = WorldCoords3D.place(.orchard)
        let c = GeometryKit3D.lilacBushCloth()
        c.position = SCNVector3(p.x + 1.25, 0.04, p.z + 0.45)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addLilBase(on root: SCNNode) {
        if root.childNode(withName: "htLilBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLilBase"
        let p = WorldCoords3D.place(.orchard)
        let b = GeometryKit3D.lilacBushBase()
        b.position = SCNVector3(p.x + 1.25, 0.01, p.z + 0.45)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addLilShadow(on root: SCNNode) {
        if root.childNode(withName: "htLilShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLilShadow"
        let p = WorldCoords3D.place(.orchard)
        let sh = GeometryKit3D.lilacBushShadow()
        sh.position = SCNVector3(p.x + 1.25, 0.005, p.z + 0.45)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishLilacBushMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
