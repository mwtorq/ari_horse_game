import SceneKit
import UIKit

/// Soft HT SoftCapBagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCapBagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJWHBlooms(on: root)
        addJWHStems(on: root)
        addJWHLeaves(on: root)
        addJWHBees(on: root)
        addJWHDew(on: root)
        addJWHGrass(on: root)
        addJWHButterfly(on: root)
        addJWHStone(on: root)
        addJWHSoil(on: root)
        addJWHCloth(on: root)
        addJWHBase(on: root)
        addJWHShadow(on: root)
        polishSoftCapBagBarnMossCrestMaterials(on: root)
    }

    private static func addJWHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJWHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWHBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softCapBagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJWHStems(on root: SCNNode) {
        if root.childNode(withName: "htJWHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWHStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softCapBagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJWHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJWHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWHLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softCapBagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJWHBees(on root: SCNNode) {
        if root.childNode(withName: "htJWHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWHBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softCapBagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJWHDew(on root: SCNNode) {
        if root.childNode(withName: "htJWHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWHDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softCapBagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJWHGrass(on root: SCNNode) {
        if root.childNode(withName: "htJWHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWHGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softCapBagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJWHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJWHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWHButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softCapBagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJWHStone(on root: SCNNode) {
        if root.childNode(withName: "htJWHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWHStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softCapBagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJWHSoil(on root: SCNNode) {
        if root.childNode(withName: "htJWHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWHSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCapBagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJWHCloth(on root: SCNNode) {
        if root.childNode(withName: "htJWHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWHCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCapBagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJWHBase(on root: SCNNode) {
        if root.childNode(withName: "htJWHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWHBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCapBagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJWHShadow(on root: SCNNode) {
        if root.childNode(withName: "htJWHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWHShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCapBagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCapBagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
