import SceneKit
import UIKit

/// Soft HT SoftHalterTowelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHalterTowelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHSBBlooms(on: root)
        addHSBStems(on: root)
        addHSBLeaves(on: root)
        addHSBBees(on: root)
        addHSBDew(on: root)
        addHSBGrass(on: root)
        addHSBButterfly(on: root)
        addHSBStone(on: root)
        addHSBSoil(on: root)
        addHSBCloth(on: root)
        addHSBBase(on: root)
        addHSBShadow(on: root)
        polishSoftHalterTowelMossCrestMaterials(on: root)
    }

    private static func addHSBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHSBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSBBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softHalterTowelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHSBStems(on root: SCNNode) {
        if root.childNode(withName: "htHSBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSBStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softHalterTowelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHSBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHSBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSBLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softHalterTowelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHSBBees(on root: SCNNode) {
        if root.childNode(withName: "htHSBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSBBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softHalterTowelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHSBDew(on root: SCNNode) {
        if root.childNode(withName: "htHSBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSBDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softHalterTowelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHSBGrass(on root: SCNNode) {
        if root.childNode(withName: "htHSBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSBGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softHalterTowelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHSBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHSBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSBButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softHalterTowelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHSBStone(on root: SCNNode) {
        if root.childNode(withName: "htHSBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSBStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softHalterTowelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHSBSoil(on root: SCNNode) {
        if root.childNode(withName: "htHSBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSBSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softHalterTowelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHSBCloth(on root: SCNNode) {
        if root.childNode(withName: "htHSBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSBCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softHalterTowelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHSBBase(on root: SCNNode) {
        if root.childNode(withName: "htHSBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSBBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softHalterTowelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHSBShadow(on root: SCNNode) {
        if root.childNode(withName: "htHSBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSBShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softHalterTowelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHalterTowelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
