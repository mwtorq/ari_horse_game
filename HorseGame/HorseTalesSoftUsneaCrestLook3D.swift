import SceneKit
import UIKit

/// Soft HT SoftUsneaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftUsneaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addUsnBlooms(on: root)
        addUsnStems(on: root)
        addUsnLeaves(on: root)
        addUsnBees(on: root)
        addUsnDew(on: root)
        addUsnGrass(on: root)
        addUsnButterfly(on: root)
        addUsnStone(on: root)
        addUsnSoil(on: root)
        addUsnCloth(on: root)
        addUsnBase(on: root)
        addUsnShadow(on: root)
        polishSoftUsneaCrestMaterials(on: root)
    }

    private static func addUsnBlooms(on root: SCNNode) {
        if root.childNode(withName: "htUsnBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUsnBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softUsneaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUsnStems(on root: SCNNode) {
        if root.childNode(withName: "htUsnStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUsnStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softUsneaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUsnLeaves(on root: SCNNode) {
        if root.childNode(withName: "htUsnLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUsnLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softUsneaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addUsnBees(on root: SCNNode) {
        if root.childNode(withName: "htUsnBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUsnBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softUsneaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUsnDew(on root: SCNNode) {
        if root.childNode(withName: "htUsnDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUsnDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softUsneaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addUsnGrass(on root: SCNNode) {
        if root.childNode(withName: "htUsnGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUsnGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softUsneaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addUsnButterfly(on root: SCNNode) {
        if root.childNode(withName: "htUsnButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUsnButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softUsneaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUsnStone(on root: SCNNode) {
        if root.childNode(withName: "htUsnStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUsnStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softUsneaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUsnSoil(on root: SCNNode) {
        if root.childNode(withName: "htUsnSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUsnSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softUsneaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUsnCloth(on root: SCNNode) {
        if root.childNode(withName: "htUsnCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUsnCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softUsneaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUsnBase(on root: SCNNode) {
        if root.childNode(withName: "htUsnBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUsnBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softUsneaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUsnShadow(on root: SCNNode) {
        if root.childNode(withName: "htUsnShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUsnShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softUsneaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftUsneaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
