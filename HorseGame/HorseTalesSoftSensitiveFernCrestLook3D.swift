import SceneKit
import UIKit

/// Soft HT SoftSensitiveFernCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSensitiveFernCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addNxaBlooms(on: root)
        addNxaStems(on: root)
        addNxaLeaves(on: root)
        addNxaBees(on: root)
        addNxaDew(on: root)
        addNxaGrass(on: root)
        addNxaButterfly(on: root)
        addNxaStone(on: root)
        addNxaSoil(on: root)
        addNxaCloth(on: root)
        addNxaBase(on: root)
        addNxaShadow(on: root)
        polishSoftSensitiveFernCrestMaterials(on: root)
    }

    private static func addNxaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htNxaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNxaBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softSensitiveFernCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNxaStems(on root: SCNNode) {
        if root.childNode(withName: "htNxaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNxaStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softSensitiveFernCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNxaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htNxaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNxaLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softSensitiveFernCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addNxaBees(on root: SCNNode) {
        if root.childNode(withName: "htNxaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNxaBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softSensitiveFernCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNxaDew(on root: SCNNode) {
        if root.childNode(withName: "htNxaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNxaDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softSensitiveFernCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addNxaGrass(on root: SCNNode) {
        if root.childNode(withName: "htNxaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNxaGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softSensitiveFernCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addNxaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htNxaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNxaButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softSensitiveFernCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNxaStone(on root: SCNNode) {
        if root.childNode(withName: "htNxaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNxaStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softSensitiveFernCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNxaSoil(on root: SCNNode) {
        if root.childNode(withName: "htNxaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNxaSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSensitiveFernCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNxaCloth(on root: SCNNode) {
        if root.childNode(withName: "htNxaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNxaCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSensitiveFernCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNxaBase(on root: SCNNode) {
        if root.childNode(withName: "htNxaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNxaBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSensitiveFernCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNxaShadow(on root: SCNNode) {
        if root.childNode(withName: "htNxaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNxaShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSensitiveFernCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSensitiveFernCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
