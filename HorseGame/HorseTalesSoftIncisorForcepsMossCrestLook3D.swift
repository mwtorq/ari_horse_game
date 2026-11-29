import SceneKit
import UIKit

/// Soft HT SoftIncisorForcepsMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftIncisorForcepsMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGEHBlooms(on: root)
        addGEHStems(on: root)
        addGEHLeaves(on: root)
        addGEHBees(on: root)
        addGEHDew(on: root)
        addGEHGrass(on: root)
        addGEHButterfly(on: root)
        addGEHStone(on: root)
        addGEHSoil(on: root)
        addGEHCloth(on: root)
        addGEHBase(on: root)
        addGEHShadow(on: root)
        polishSoftIncisorForcepsMossCrestMaterials(on: root)
    }

    private static func addGEHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGEHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEHBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softIncisorForcepsMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGEHStems(on root: SCNNode) {
        if root.childNode(withName: "htGEHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEHStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softIncisorForcepsMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGEHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGEHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEHLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softIncisorForcepsMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGEHBees(on root: SCNNode) {
        if root.childNode(withName: "htGEHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEHBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softIncisorForcepsMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGEHDew(on root: SCNNode) {
        if root.childNode(withName: "htGEHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEHDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softIncisorForcepsMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGEHGrass(on root: SCNNode) {
        if root.childNode(withName: "htGEHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEHGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softIncisorForcepsMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGEHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGEHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEHButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softIncisorForcepsMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGEHStone(on root: SCNNode) {
        if root.childNode(withName: "htGEHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEHStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softIncisorForcepsMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGEHSoil(on root: SCNNode) {
        if root.childNode(withName: "htGEHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEHSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softIncisorForcepsMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGEHCloth(on root: SCNNode) {
        if root.childNode(withName: "htGEHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEHCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softIncisorForcepsMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGEHBase(on root: SCNNode) {
        if root.childNode(withName: "htGEHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEHBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softIncisorForcepsMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGEHShadow(on root: SCNNode) {
        if root.childNode(withName: "htGEHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEHShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softIncisorForcepsMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftIncisorForcepsMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
