import SceneKit
import UIKit

/// Soft HT SoftScrollDryBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScrollDryBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJJHBlooms(on: root)
        addJJHStems(on: root)
        addJJHLeaves(on: root)
        addJJHBees(on: root)
        addJJHDew(on: root)
        addJJHGrass(on: root)
        addJJHButterfly(on: root)
        addJJHStone(on: root)
        addJJHSoil(on: root)
        addJJHCloth(on: root)
        addJJHBase(on: root)
        addJJHShadow(on: root)
        polishSoftScrollDryBarnMossCrestMaterials(on: root)
    }

    private static func addJJHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJJHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJHBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softScrollDryBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJJHStems(on root: SCNNode) {
        if root.childNode(withName: "htJJHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJHStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softScrollDryBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJJHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJJHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJHLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softScrollDryBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJJHBees(on root: SCNNode) {
        if root.childNode(withName: "htJJHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJHBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softScrollDryBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJJHDew(on root: SCNNode) {
        if root.childNode(withName: "htJJHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJHDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softScrollDryBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJJHGrass(on root: SCNNode) {
        if root.childNode(withName: "htJJHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJHGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softScrollDryBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJJHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJJHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJHButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softScrollDryBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJJHStone(on root: SCNNode) {
        if root.childNode(withName: "htJJHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJHStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softScrollDryBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJJHSoil(on root: SCNNode) {
        if root.childNode(withName: "htJJHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJHSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softScrollDryBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJJHCloth(on root: SCNNode) {
        if root.childNode(withName: "htJJHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJHCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softScrollDryBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJJHBase(on root: SCNNode) {
        if root.childNode(withName: "htJJHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJHBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softScrollDryBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJJHShadow(on root: SCNNode) {
        if root.childNode(withName: "htJJHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJHShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softScrollDryBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScrollDryBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
