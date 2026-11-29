import SceneKit
import UIKit

/// Soft HT SoftThreadDryBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftThreadDryBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJZHBlooms(on: root)
        addJZHStems(on: root)
        addJZHLeaves(on: root)
        addJZHBees(on: root)
        addJZHDew(on: root)
        addJZHGrass(on: root)
        addJZHButterfly(on: root)
        addJZHStone(on: root)
        addJZHSoil(on: root)
        addJZHCloth(on: root)
        addJZHBase(on: root)
        addJZHShadow(on: root)
        polishSoftThreadDryBarnMossCrestMaterials(on: root)
    }

    private static func addJZHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJZHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZHBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softThreadDryBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJZHStems(on root: SCNNode) {
        if root.childNode(withName: "htJZHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZHStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softThreadDryBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJZHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJZHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZHLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softThreadDryBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJZHBees(on root: SCNNode) {
        if root.childNode(withName: "htJZHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZHBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softThreadDryBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJZHDew(on root: SCNNode) {
        if root.childNode(withName: "htJZHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZHDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softThreadDryBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJZHGrass(on root: SCNNode) {
        if root.childNode(withName: "htJZHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZHGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softThreadDryBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJZHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJZHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZHButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softThreadDryBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJZHStone(on root: SCNNode) {
        if root.childNode(withName: "htJZHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZHStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softThreadDryBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJZHSoil(on root: SCNNode) {
        if root.childNode(withName: "htJZHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZHSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softThreadDryBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJZHCloth(on root: SCNNode) {
        if root.childNode(withName: "htJZHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZHCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softThreadDryBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJZHBase(on root: SCNNode) {
        if root.childNode(withName: "htJZHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZHBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softThreadDryBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJZHShadow(on root: SCNNode) {
        if root.childNode(withName: "htJZHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZHShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softThreadDryBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftThreadDryBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
