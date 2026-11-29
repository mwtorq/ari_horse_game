import SceneKit
import UIKit

/// Soft HT SoftGladeFernCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGladeFernCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGxaBlooms(on: root)
        addGxaStems(on: root)
        addGxaLeaves(on: root)
        addGxaBees(on: root)
        addGxaDew(on: root)
        addGxaGrass(on: root)
        addGxaButterfly(on: root)
        addGxaStone(on: root)
        addGxaSoil(on: root)
        addGxaCloth(on: root)
        addGxaBase(on: root)
        addGxaShadow(on: root)
        polishSoftGladeFernCrestMaterials(on: root)
    }

    private static func addGxaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGxaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGxaBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softGladeFernCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGxaStems(on root: SCNNode) {
        if root.childNode(withName: "htGxaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGxaStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softGladeFernCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGxaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGxaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGxaLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softGladeFernCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGxaBees(on root: SCNNode) {
        if root.childNode(withName: "htGxaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGxaBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softGladeFernCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGxaDew(on root: SCNNode) {
        if root.childNode(withName: "htGxaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGxaDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softGladeFernCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGxaGrass(on root: SCNNode) {
        if root.childNode(withName: "htGxaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGxaGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softGladeFernCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGxaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGxaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGxaButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softGladeFernCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGxaStone(on root: SCNNode) {
        if root.childNode(withName: "htGxaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGxaStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softGladeFernCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGxaSoil(on root: SCNNode) {
        if root.childNode(withName: "htGxaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGxaSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGladeFernCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGxaCloth(on root: SCNNode) {
        if root.childNode(withName: "htGxaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGxaCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGladeFernCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGxaBase(on root: SCNNode) {
        if root.childNode(withName: "htGxaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGxaBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGladeFernCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGxaShadow(on root: SCNNode) {
        if root.childNode(withName: "htGxaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGxaShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGladeFernCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGladeFernCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
