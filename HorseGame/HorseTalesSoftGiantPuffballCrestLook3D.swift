import SceneKit
import UIKit

/// Soft HT SoftGiantPuffballCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGiantPuffballCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFccBlooms(on: root)
        addFccStems(on: root)
        addFccLeaves(on: root)
        addFccBees(on: root)
        addFccDew(on: root)
        addFccGrass(on: root)
        addFccButterfly(on: root)
        addFccStone(on: root)
        addFccSoil(on: root)
        addFccCloth(on: root)
        addFccBase(on: root)
        addFccShadow(on: root)
        polishSoftGiantPuffballCrestMaterials(on: root)
    }

    private static func addFccBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFccBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFccBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softGiantPuffballCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFccStems(on root: SCNNode) {
        if root.childNode(withName: "htFccStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFccStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softGiantPuffballCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFccLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFccLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFccLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softGiantPuffballCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFccBees(on root: SCNNode) {
        if root.childNode(withName: "htFccBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFccBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softGiantPuffballCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFccDew(on root: SCNNode) {
        if root.childNode(withName: "htFccDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFccDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softGiantPuffballCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFccGrass(on root: SCNNode) {
        if root.childNode(withName: "htFccGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFccGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softGiantPuffballCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFccButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFccButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFccButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softGiantPuffballCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFccStone(on root: SCNNode) {
        if root.childNode(withName: "htFccStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFccStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softGiantPuffballCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFccSoil(on root: SCNNode) {
        if root.childNode(withName: "htFccSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFccSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGiantPuffballCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFccCloth(on root: SCNNode) {
        if root.childNode(withName: "htFccCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFccCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGiantPuffballCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFccBase(on root: SCNNode) {
        if root.childNode(withName: "htFccBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFccBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGiantPuffballCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFccShadow(on root: SCNNode) {
        if root.childNode(withName: "htFccShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFccShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGiantPuffballCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGiantPuffballCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
