import SceneKit
import UIKit

/// Soft HT SoftSealShelfBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSealShelfBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJKHBlooms(on: root)
        addJKHStems(on: root)
        addJKHLeaves(on: root)
        addJKHBees(on: root)
        addJKHDew(on: root)
        addJKHGrass(on: root)
        addJKHButterfly(on: root)
        addJKHStone(on: root)
        addJKHSoil(on: root)
        addJKHCloth(on: root)
        addJKHBase(on: root)
        addJKHShadow(on: root)
        polishSoftSealShelfBarnMossCrestMaterials(on: root)
    }

    private static func addJKHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJKHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKHBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSealShelfBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJKHStems(on root: SCNNode) {
        if root.childNode(withName: "htJKHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKHStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSealShelfBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJKHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJKHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKHLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSealShelfBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJKHBees(on root: SCNNode) {
        if root.childNode(withName: "htJKHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKHBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSealShelfBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJKHDew(on root: SCNNode) {
        if root.childNode(withName: "htJKHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKHDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSealShelfBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJKHGrass(on root: SCNNode) {
        if root.childNode(withName: "htJKHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKHGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSealShelfBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJKHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJKHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKHButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSealShelfBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJKHStone(on root: SCNNode) {
        if root.childNode(withName: "htJKHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKHStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSealShelfBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJKHSoil(on root: SCNNode) {
        if root.childNode(withName: "htJKHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKHSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSealShelfBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJKHCloth(on root: SCNNode) {
        if root.childNode(withName: "htJKHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKHCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSealShelfBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJKHBase(on root: SCNNode) {
        if root.childNode(withName: "htJKHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKHBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSealShelfBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJKHShadow(on root: SCNNode) {
        if root.childNode(withName: "htJKHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKHShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSealShelfBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSealShelfBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
