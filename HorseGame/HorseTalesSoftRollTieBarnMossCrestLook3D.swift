import SceneKit
import UIKit

/// Soft HT SoftRollTieBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRollTieBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJTHBlooms(on: root)
        addJTHStems(on: root)
        addJTHLeaves(on: root)
        addJTHBees(on: root)
        addJTHDew(on: root)
        addJTHGrass(on: root)
        addJTHButterfly(on: root)
        addJTHStone(on: root)
        addJTHSoil(on: root)
        addJTHCloth(on: root)
        addJTHBase(on: root)
        addJTHShadow(on: root)
        polishSoftRollTieBarnMossCrestMaterials(on: root)
    }

    private static func addJTHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJTHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTHBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softRollTieBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJTHStems(on root: SCNNode) {
        if root.childNode(withName: "htJTHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTHStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softRollTieBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJTHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJTHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTHLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softRollTieBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJTHBees(on root: SCNNode) {
        if root.childNode(withName: "htJTHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTHBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softRollTieBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJTHDew(on root: SCNNode) {
        if root.childNode(withName: "htJTHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTHDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softRollTieBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJTHGrass(on root: SCNNode) {
        if root.childNode(withName: "htJTHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTHGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softRollTieBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJTHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJTHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTHButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softRollTieBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJTHStone(on root: SCNNode) {
        if root.childNode(withName: "htJTHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTHStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softRollTieBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJTHSoil(on root: SCNNode) {
        if root.childNode(withName: "htJTHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTHSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRollTieBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJTHCloth(on root: SCNNode) {
        if root.childNode(withName: "htJTHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTHCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRollTieBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJTHBase(on root: SCNNode) {
        if root.childNode(withName: "htJTHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTHBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRollTieBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJTHShadow(on root: SCNNode) {
        if root.childNode(withName: "htJTHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTHShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRollTieBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRollTieBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
