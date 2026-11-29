import SceneKit
import UIKit

/// Soft HT SoftTeaRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTeaRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAGHBlooms(on: root)
        addAGHStems(on: root)
        addAGHLeaves(on: root)
        addAGHBees(on: root)
        addAGHDew(on: root)
        addAGHGrass(on: root)
        addAGHButterfly(on: root)
        addAGHStone(on: root)
        addAGHSoil(on: root)
        addAGHCloth(on: root)
        addAGHBase(on: root)
        addAGHShadow(on: root)
        polishSoftTeaRowMossCrestMaterials(on: root)
    }

    private static func addAGHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAGHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGHBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTeaRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAGHStems(on root: SCNNode) {
        if root.childNode(withName: "htAGHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGHStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTeaRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAGHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAGHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGHLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTeaRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAGHBees(on root: SCNNode) {
        if root.childNode(withName: "htAGHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGHBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTeaRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAGHDew(on root: SCNNode) {
        if root.childNode(withName: "htAGHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGHDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTeaRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAGHGrass(on root: SCNNode) {
        if root.childNode(withName: "htAGHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGHGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTeaRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAGHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAGHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGHButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTeaRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAGHStone(on root: SCNNode) {
        if root.childNode(withName: "htAGHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGHStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTeaRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAGHSoil(on root: SCNNode) {
        if root.childNode(withName: "htAGHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGHSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTeaRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAGHCloth(on root: SCNNode) {
        if root.childNode(withName: "htAGHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGHCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTeaRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAGHBase(on root: SCNNode) {
        if root.childNode(withName: "htAGHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGHBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTeaRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAGHShadow(on root: SCNNode) {
        if root.childNode(withName: "htAGHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGHShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTeaRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTeaRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
