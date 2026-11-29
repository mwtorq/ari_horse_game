import SceneKit
import UIKit

/// Soft HT SoftRussulaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRussulaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addRusBlooms(on: root)
        addRusStems(on: root)
        addRusLeaves(on: root)
        addRusBees(on: root)
        addRusDew(on: root)
        addRusGrass(on: root)
        addRusButterfly(on: root)
        addRusStone(on: root)
        addRusSoil(on: root)
        addRusCloth(on: root)
        addRusBase(on: root)
        addRusShadow(on: root)
        polishSoftRussulaCrestMaterials(on: root)
    }

    private static func addRusBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRusBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRusBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softRussulaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRusStems(on root: SCNNode) {
        if root.childNode(withName: "htRusStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRusStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softRussulaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRusLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRusLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRusLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softRussulaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRusBees(on root: SCNNode) {
        if root.childNode(withName: "htRusBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRusBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softRussulaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRusDew(on root: SCNNode) {
        if root.childNode(withName: "htRusDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRusDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softRussulaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRusGrass(on root: SCNNode) {
        if root.childNode(withName: "htRusGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRusGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softRussulaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRusButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRusButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRusButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softRussulaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRusStone(on root: SCNNode) {
        if root.childNode(withName: "htRusStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRusStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softRussulaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRusSoil(on root: SCNNode) {
        if root.childNode(withName: "htRusSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRusSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRussulaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRusCloth(on root: SCNNode) {
        if root.childNode(withName: "htRusCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRusCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRussulaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRusBase(on root: SCNNode) {
        if root.childNode(withName: "htRusBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRusBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRussulaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRusShadow(on root: SCNNode) {
        if root.childNode(withName: "htRusShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRusShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRussulaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRussulaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
