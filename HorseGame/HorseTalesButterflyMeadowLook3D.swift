import SceneKit
import UIKit

/// Soft HT ButterflyMeadow accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesButterflyMeadowLook3D {

    static func applyAll(on root: SCNNode) {
        addBfmBlooms(on: root)
        addBfmStems(on: root)
        addBfmLeaves(on: root)
        addBfmBees(on: root)
        addBfmDew(on: root)
        addBfmGrass(on: root)
        addBfmButterfly(on: root)
        addBfmStone(on: root)
        addBfmSoil(on: root)
        addBfmCloth(on: root)
        addBfmBase(on: root)
        addBfmShadow(on: root)
        polishButterflyMeadowMaterials(on: root)
    }

    private static func addBfmBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBfmBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBfmBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.butterflyMeadowBloom(index: i)
            b.position = SCNVector3(p.x + 0.35 + Float(i % 4) * 0.12, 0.12, p.z + 0.5 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBfmStems(on root: SCNNode) {
        if root.childNode(withName: "htBfmStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBfmStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.butterflyMeadowStem(index: i)
            st.position = SCNVector3(p.x + 0.35 + Float(i % 4) * 0.12, 0.06, p.z + 0.5 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBfmLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBfmLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBfmLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.butterflyMeadowLeaf(index: i)
            l.position = SCNVector3(p.x + 0.3 + Float(i) * 0.12, 0.15, p.z + 0.45)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBfmBees(on root: SCNNode) {
        if root.childNode(withName: "htBfmBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBfmBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.butterflyMeadowBee(index: i)
            b.position = SCNVector3(p.x + 0.44999999999999996 + Float(i) * 0.12, 0.28, p.z + 0.6)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBfmDew(on root: SCNNode) {
        if root.childNode(withName: "htBfmDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBfmDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.butterflyMeadowDew(index: i)
            d.position = SCNVector3(p.x + 0.39999999999999997 + Float(i) * 0.08, 0.08, p.z + 0.55)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBfmGrass(on root: SCNNode) {
        if root.childNode(withName: "htBfmGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBfmGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.butterflyMeadowGrass(index: i)
            g.position = SCNVector3(p.x + 0.24999999999999997 + Float(i) * 0.1, 0.13999999999999999, p.z + 0.4)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBfmButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBfmButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBfmButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.butterflyMeadowButterfly(index: i)
            b.position = SCNVector3(p.x + 0.5 + Float(i) * 0.2, 0.34, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBfmStone(on root: SCNNode) {
        if root.childNode(withName: "htBfmStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBfmStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.butterflyMeadowStone(index: i)
            st.position = SCNVector3(p.x + 0.19999999999999998 + Float(i) * 0.18, 0.05, p.z + 0.65)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBfmSoil(on root: SCNNode) {
        if root.childNode(withName: "htBfmSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBfmSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let so = GeometryKit3D.butterflyMeadowSoil()
        so.position = SCNVector3(p.x + 0.5, 0.03, p.z + 0.55)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addBfmCloth(on root: SCNNode) {
        if root.childNode(withName: "htBfmCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBfmCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let c = GeometryKit3D.butterflyMeadowCloth()
        c.position = SCNVector3(p.x + 0.5, 0.04, p.z + 0.55)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addBfmBase(on root: SCNNode) {
        if root.childNode(withName: "htBfmBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBfmBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let b = GeometryKit3D.butterflyMeadowBase()
        b.position = SCNVector3(p.x + 0.5, 0.01, p.z + 0.55)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addBfmShadow(on root: SCNNode) {
        if root.childNode(withName: "htBfmShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBfmShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let sh = GeometryKit3D.butterflyMeadowShadow()
        sh.position = SCNVector3(p.x + 0.5, 0.005, p.z + 0.55)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishButterflyMeadowMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
