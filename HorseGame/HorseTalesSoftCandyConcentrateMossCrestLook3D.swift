import SceneKit
import UIKit

/// Soft HT SoftCandyConcentrateMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCandyConcentrateMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEQBBlooms(on: root)
        addEQBStems(on: root)
        addEQBLeaves(on: root)
        addEQBBees(on: root)
        addEQBDew(on: root)
        addEQBGrass(on: root)
        addEQBButterfly(on: root)
        addEQBStone(on: root)
        addEQBSoil(on: root)
        addEQBCloth(on: root)
        addEQBBase(on: root)
        addEQBShadow(on: root)
        polishSoftCandyConcentrateMossCrestMaterials(on: root)
    }

    private static func addEQBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEQBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQBBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softCandyConcentrateMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEQBStems(on root: SCNNode) {
        if root.childNode(withName: "htEQBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQBStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softCandyConcentrateMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEQBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEQBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQBLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softCandyConcentrateMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEQBBees(on root: SCNNode) {
        if root.childNode(withName: "htEQBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQBBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softCandyConcentrateMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEQBDew(on root: SCNNode) {
        if root.childNode(withName: "htEQBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQBDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softCandyConcentrateMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEQBGrass(on root: SCNNode) {
        if root.childNode(withName: "htEQBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQBGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softCandyConcentrateMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEQBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEQBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQBButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softCandyConcentrateMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEQBStone(on root: SCNNode) {
        if root.childNode(withName: "htEQBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQBStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softCandyConcentrateMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEQBSoil(on root: SCNNode) {
        if root.childNode(withName: "htEQBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQBSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCandyConcentrateMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEQBCloth(on root: SCNNode) {
        if root.childNode(withName: "htEQBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQBCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCandyConcentrateMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEQBBase(on root: SCNNode) {
        if root.childNode(withName: "htEQBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQBBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCandyConcentrateMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEQBShadow(on root: SCNNode) {
        if root.childNode(withName: "htEQBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQBShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCandyConcentrateMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCandyConcentrateMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
