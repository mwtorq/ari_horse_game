import SceneKit
import UIKit

/// Soft HT SoftCrownFrameBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrownFrameBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJHBBlooms(on: root)
        addJHBStems(on: root)
        addJHBLeaves(on: root)
        addJHBBees(on: root)
        addJHBDew(on: root)
        addJHBGrass(on: root)
        addJHBButterfly(on: root)
        addJHBStone(on: root)
        addJHBSoil(on: root)
        addJHBCloth(on: root)
        addJHBBase(on: root)
        addJHBShadow(on: root)
        polishSoftCrownFrameBarnMossCrestMaterials(on: root)
    }

    private static func addJHBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJHBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHBBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrownFrameBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJHBStems(on root: SCNNode) {
        if root.childNode(withName: "htJHBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHBStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrownFrameBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJHBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJHBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHBLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrownFrameBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJHBBees(on root: SCNNode) {
        if root.childNode(withName: "htJHBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHBBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrownFrameBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJHBDew(on root: SCNNode) {
        if root.childNode(withName: "htJHBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHBDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrownFrameBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJHBGrass(on root: SCNNode) {
        if root.childNode(withName: "htJHBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHBGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrownFrameBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJHBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJHBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHBButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrownFrameBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJHBStone(on root: SCNNode) {
        if root.childNode(withName: "htJHBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHBStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrownFrameBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJHBSoil(on root: SCNNode) {
        if root.childNode(withName: "htJHBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHBSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCrownFrameBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJHBCloth(on root: SCNNode) {
        if root.childNode(withName: "htJHBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHBCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCrownFrameBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJHBBase(on root: SCNNode) {
        if root.childNode(withName: "htJHBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHBBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCrownFrameBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJHBShadow(on root: SCNNode) {
        if root.childNode(withName: "htJHBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHBShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCrownFrameBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrownFrameBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
