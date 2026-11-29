import SceneKit
import UIKit

/// Soft HT SoftReinRubberMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftReinRubberMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHUBBlooms(on: root)
        addHUBStems(on: root)
        addHUBLeaves(on: root)
        addHUBBees(on: root)
        addHUBDew(on: root)
        addHUBGrass(on: root)
        addHUBButterfly(on: root)
        addHUBStone(on: root)
        addHUBSoil(on: root)
        addHUBCloth(on: root)
        addHUBBase(on: root)
        addHUBShadow(on: root)
        polishSoftReinRubberMossCrestMaterials(on: root)
    }

    private static func addHUBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHUBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUBBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softReinRubberMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHUBStems(on root: SCNNode) {
        if root.childNode(withName: "htHUBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUBStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softReinRubberMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHUBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHUBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUBLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softReinRubberMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHUBBees(on root: SCNNode) {
        if root.childNode(withName: "htHUBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUBBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softReinRubberMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHUBDew(on root: SCNNode) {
        if root.childNode(withName: "htHUBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUBDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softReinRubberMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHUBGrass(on root: SCNNode) {
        if root.childNode(withName: "htHUBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUBGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softReinRubberMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHUBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHUBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUBButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softReinRubberMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHUBStone(on root: SCNNode) {
        if root.childNode(withName: "htHUBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUBStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softReinRubberMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHUBSoil(on root: SCNNode) {
        if root.childNode(withName: "htHUBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUBSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softReinRubberMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHUBCloth(on root: SCNNode) {
        if root.childNode(withName: "htHUBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUBCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softReinRubberMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHUBBase(on root: SCNNode) {
        if root.childNode(withName: "htHUBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUBBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softReinRubberMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHUBShadow(on root: SCNNode) {
        if root.childNode(withName: "htHUBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUBShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softReinRubberMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftReinRubberMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
