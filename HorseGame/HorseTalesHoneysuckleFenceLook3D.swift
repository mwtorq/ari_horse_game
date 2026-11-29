import SceneKit
import UIKit

/// Soft HT HoneysuckleFence accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesHoneysuckleFenceLook3D {

    static func applyAll(on root: SCNNode) {
        addHonBlooms(on: root)
        addHonStems(on: root)
        addHonLeaves(on: root)
        addHonBees(on: root)
        addHonDew(on: root)
        addHonGrass(on: root)
        addHonButterfly(on: root)
        addHonStone(on: root)
        addHonSoil(on: root)
        addHonCloth(on: root)
        addHonBase(on: root)
        addHonShadow(on: root)
        polishHoneysuckleFenceMaterials(on: root)
    }

    private static func addHonBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHonBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHonBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.honeysuckleFenceBloom(index: i)
            b.position = SCNVector3(p.x + -0.7 + Float(i % 4) * 0.12, 0.28, p.z + 1.1 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHonStems(on root: SCNNode) {
        if root.childNode(withName: "htHonStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHonStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let s = GeometryKit3D.honeysuckleFenceStem(index: i)
            s.position = SCNVector3(p.x + -0.7 + Float(i % 4) * 0.12, 0.14, p.z + 1.1 + Float(i / 4) * 0.12)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addHonLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHonLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHonLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.honeysuckleFenceLeaf(index: i)
            l.position = SCNVector3(p.x + -0.75 + Float(i) * 0.12, 0.1, p.z + 1.05)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHonBees(on root: SCNNode) {
        if root.childNode(withName: "htHonBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHonBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.honeysuckleFenceBee(index: i)
            b.position = SCNVector3(p.x + -0.6 + Float(i) * 0.12, 0.42, p.z + 1.2000000000000002)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHonDew(on root: SCNNode) {
        if root.childNode(withName: "htHonDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHonDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.honeysuckleFenceDew(index: i)
            d.position = SCNVector3(p.x + -0.6499999999999999 + Float(i) * 0.08, 0.22, p.z + 1.1500000000000001)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHonGrass(on root: SCNNode) {
        if root.childNode(withName: "htHonGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHonGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.honeysuckleFenceGrass(index: i)
            g.position = SCNVector3(p.x + -0.7999999999999999 + Float(i) * 0.1, 0.1, p.z + 1.0)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHonButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHonButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHonButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.honeysuckleFenceButterfly(index: i)
            b.position = SCNVector3(p.x + -0.5499999999999999 + Float(i) * 0.2, 0.48, p.z + 1.25)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHonStone(on root: SCNNode) {
        if root.childNode(withName: "htHonStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHonStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let s = GeometryKit3D.honeysuckleFenceStone(index: i)
            s.position = SCNVector3(p.x + -0.85 + Float(i) * 0.18, 0.05, p.z + 1.25)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addHonSoil(on root: SCNNode) {
        if root.childNode(withName: "htHonSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHonSoil"
        let p = WorldCoords3D.place(.pasture)
        let s = GeometryKit3D.honeysuckleFenceSoil()
        s.position = SCNVector3(p.x + -0.5499999999999999, 0.03, p.z + 1.1500000000000001)
        group.addChildNode(s)
        root.addChildNode(group)
    }
    private static func addHonCloth(on root: SCNNode) {
        if root.childNode(withName: "htHonCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHonCloth"
        let p = WorldCoords3D.place(.pasture)
        let c = GeometryKit3D.honeysuckleFenceCloth()
        c.position = SCNVector3(p.x + -0.5499999999999999, 0.04, p.z + 1.1500000000000001)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addHonBase(on root: SCNNode) {
        if root.childNode(withName: "htHonBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHonBase"
        let p = WorldCoords3D.place(.pasture)
        let b = GeometryKit3D.honeysuckleFenceBase()
        b.position = SCNVector3(p.x + -0.5499999999999999, 0.01, p.z + 1.1500000000000001)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addHonShadow(on root: SCNNode) {
        if root.childNode(withName: "htHonShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHonShadow"
        let p = WorldCoords3D.place(.pasture)
        let sh = GeometryKit3D.honeysuckleFenceShadow()
        sh.position = SCNVector3(p.x + -0.5499999999999999, 0.005, p.z + 1.1500000000000001)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishHoneysuckleFenceMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
