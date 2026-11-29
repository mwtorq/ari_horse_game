import SceneKit
import UIKit

/// Soft HT MarigoldPot accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesMarigoldPotLook3D {

    static func applyAll(on root: SCNNode) {
        addMariBlooms(on: root)
        addMariStems(on: root)
        addMariLeaves(on: root)
        addMariBees(on: root)
        addMariDew(on: root)
        addMariGrass(on: root)
        addMariButterfly(on: root)
        addMariStone(on: root)
        addMariSoil(on: root)
        addMariCloth(on: root)
        addMariBase(on: root)
        addMariShadow(on: root)
        polishMarigoldPotMaterials(on: root)
    }

    private static func addMariBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMariBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMariBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.marigoldPotBloom(index: i)
            b.position = SCNVector3(p.x + -0.7 + Float(i % 4) * 0.12, 0.2, p.z + 0.6 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMariStems(on root: SCNNode) {
        if root.childNode(withName: "htMariStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMariStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let s = GeometryKit3D.marigoldPotStem(index: i)
            s.position = SCNVector3(p.x + -0.7 + Float(i % 4) * 0.12, 0.1, p.z + 0.6 + Float(i / 4) * 0.12)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addMariLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMariLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMariLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.marigoldPotLeaf(index: i)
            l.position = SCNVector3(p.x + -0.75 + Float(i) * 0.12, 0.08, p.z + 0.5499999999999999)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMariBees(on root: SCNNode) {
        if root.childNode(withName: "htMariBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMariBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.marigoldPotBee(index: i)
            b.position = SCNVector3(p.x + -0.6 + Float(i) * 0.12, 0.35, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMariDew(on root: SCNNode) {
        if root.childNode(withName: "htMariDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMariDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.marigoldPotDew(index: i)
            d.position = SCNVector3(p.x + -0.6499999999999999 + Float(i) * 0.08, 0.18, p.z + 0.65)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMariGrass(on root: SCNNode) {
        if root.childNode(withName: "htMariGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMariGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.marigoldPotGrass(index: i)
            g.position = SCNVector3(p.x + -0.7999999999999999 + Float(i) * 0.1, 0.1, p.z + 0.5)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMariButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMariButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMariButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.marigoldPotButterfly(index: i)
            b.position = SCNVector3(p.x + -0.5499999999999999 + Float(i) * 0.2, 0.4, p.z + 0.75)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMariStone(on root: SCNNode) {
        if root.childNode(withName: "htMariStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMariStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let s = GeometryKit3D.marigoldPotStone(index: i)
            s.position = SCNVector3(p.x + -0.85 + Float(i) * 0.18, 0.05, p.z + 0.75)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addMariSoil(on root: SCNNode) {
        if root.childNode(withName: "htMariSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMariSoil"
        let p = WorldCoords3D.place(.house)
        let s = GeometryKit3D.marigoldPotSoil()
        s.position = SCNVector3(p.x + -0.5499999999999999, 0.03, p.z + 0.65)
        group.addChildNode(s)
        root.addChildNode(group)
    }
    private static func addMariCloth(on root: SCNNode) {
        if root.childNode(withName: "htMariCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMariCloth"
        let p = WorldCoords3D.place(.house)
        let c = GeometryKit3D.marigoldPotCloth()
        c.position = SCNVector3(p.x + -0.5499999999999999, 0.04, p.z + 0.65)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addMariBase(on root: SCNNode) {
        if root.childNode(withName: "htMariBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMariBase"
        let p = WorldCoords3D.place(.house)
        let b = GeometryKit3D.marigoldPotBase()
        b.position = SCNVector3(p.x + -0.5499999999999999, 0.01, p.z + 0.65)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addMariShadow(on root: SCNNode) {
        if root.childNode(withName: "htMariShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMariShadow"
        let p = WorldCoords3D.place(.house)
        let sh = GeometryKit3D.marigoldPotShadow()
        sh.position = SCNVector3(p.x + -0.5499999999999999, 0.005, p.z + 0.65)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishMarigoldPotMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
