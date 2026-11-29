import SceneKit
import UIKit

/// Soft HT SoftAwardLabelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAwardLabelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJAHBlooms(on: root)
        addJAHStems(on: root)
        addJAHLeaves(on: root)
        addJAHBees(on: root)
        addJAHDew(on: root)
        addJAHGrass(on: root)
        addJAHButterfly(on: root)
        addJAHStone(on: root)
        addJAHSoil(on: root)
        addJAHCloth(on: root)
        addJAHBase(on: root)
        addJAHShadow(on: root)
        polishSoftAwardLabelMossCrestMaterials(on: root)
    }

    private static func addJAHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJAHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAHBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softAwardLabelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJAHStems(on root: SCNNode) {
        if root.childNode(withName: "htJAHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAHStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softAwardLabelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJAHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJAHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAHLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softAwardLabelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJAHBees(on root: SCNNode) {
        if root.childNode(withName: "htJAHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAHBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softAwardLabelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJAHDew(on root: SCNNode) {
        if root.childNode(withName: "htJAHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAHDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softAwardLabelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJAHGrass(on root: SCNNode) {
        if root.childNode(withName: "htJAHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAHGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softAwardLabelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJAHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJAHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAHButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softAwardLabelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJAHStone(on root: SCNNode) {
        if root.childNode(withName: "htJAHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAHStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softAwardLabelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJAHSoil(on root: SCNNode) {
        if root.childNode(withName: "htJAHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAHSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAwardLabelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJAHCloth(on root: SCNNode) {
        if root.childNode(withName: "htJAHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAHCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAwardLabelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJAHBase(on root: SCNNode) {
        if root.childNode(withName: "htJAHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAHBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAwardLabelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJAHShadow(on root: SCNNode) {
        if root.childNode(withName: "htJAHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAHShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAwardLabelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAwardLabelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
