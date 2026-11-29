import SceneKit
import UIKit

/// Soft HT SoftGuajilloCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGuajilloCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGujBlooms(on: root)
        addGujStems(on: root)
        addGujLeaves(on: root)
        addGujBees(on: root)
        addGujDew(on: root)
        addGujGrass(on: root)
        addGujButterfly(on: root)
        addGujStone(on: root)
        addGujSoil(on: root)
        addGujCloth(on: root)
        addGujBase(on: root)
        addGujShadow(on: root)
        polishSoftGuajilloCrestMaterials(on: root)
    }

    private static func addGujBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGujBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGujBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softGuajilloCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGujStems(on root: SCNNode) {
        if root.childNode(withName: "htGujStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGujStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softGuajilloCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGujLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGujLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGujLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softGuajilloCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGujBees(on root: SCNNode) {
        if root.childNode(withName: "htGujBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGujBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softGuajilloCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGujDew(on root: SCNNode) {
        if root.childNode(withName: "htGujDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGujDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softGuajilloCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGujGrass(on root: SCNNode) {
        if root.childNode(withName: "htGujGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGujGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softGuajilloCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGujButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGujButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGujButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softGuajilloCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGujStone(on root: SCNNode) {
        if root.childNode(withName: "htGujStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGujStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softGuajilloCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGujSoil(on root: SCNNode) {
        if root.childNode(withName: "htGujSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGujSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGuajilloCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGujCloth(on root: SCNNode) {
        if root.childNode(withName: "htGujCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGujCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGuajilloCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGujBase(on root: SCNNode) {
        if root.childNode(withName: "htGujBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGujBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGuajilloCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGujShadow(on root: SCNNode) {
        if root.childNode(withName: "htGujShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGujShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGuajilloCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGuajilloCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
