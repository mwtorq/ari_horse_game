import SceneKit
import UIKit

/// Soft HT SoftPurpleConeCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPurpleConeCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPccBlooms(on: root)
        addPccStems(on: root)
        addPccLeaves(on: root)
        addPccBees(on: root)
        addPccDew(on: root)
        addPccGrass(on: root)
        addPccButterfly(on: root)
        addPccStone(on: root)
        addPccSoil(on: root)
        addPccCloth(on: root)
        addPccBase(on: root)
        addPccShadow(on: root)
        polishSoftPurpleConeCrestMaterials(on: root)
    }

    private static func addPccBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPccBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPccBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPurpleConeCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPccStems(on root: SCNNode) {
        if root.childNode(withName: "htPccStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPccStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPurpleConeCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPccLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPccLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPccLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPurpleConeCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPccBees(on root: SCNNode) {
        if root.childNode(withName: "htPccBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPccBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPurpleConeCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPccDew(on root: SCNNode) {
        if root.childNode(withName: "htPccDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPccDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPurpleConeCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPccGrass(on root: SCNNode) {
        if root.childNode(withName: "htPccGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPccGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPurpleConeCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPccButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPccButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPccButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPurpleConeCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPccStone(on root: SCNNode) {
        if root.childNode(withName: "htPccStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPccStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPurpleConeCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPccSoil(on root: SCNNode) {
        if root.childNode(withName: "htPccSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPccSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPurpleConeCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPccCloth(on root: SCNNode) {
        if root.childNode(withName: "htPccCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPccCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPurpleConeCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPccBase(on root: SCNNode) {
        if root.childNode(withName: "htPccBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPccBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPurpleConeCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPccShadow(on root: SCNNode) {
        if root.childNode(withName: "htPccShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPccShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPurpleConeCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPurpleConeCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
