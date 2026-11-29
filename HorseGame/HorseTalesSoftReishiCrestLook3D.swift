import SceneKit
import UIKit

/// Soft HT SoftReishiCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftReishiCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addReiBlooms(on: root)
        addReiStems(on: root)
        addReiLeaves(on: root)
        addReiBees(on: root)
        addReiDew(on: root)
        addReiGrass(on: root)
        addReiButterfly(on: root)
        addReiStone(on: root)
        addReiSoil(on: root)
        addReiCloth(on: root)
        addReiBase(on: root)
        addReiShadow(on: root)
        polishSoftReishiCrestMaterials(on: root)
    }

    private static func addReiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htReiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htReiBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softReishiCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addReiStems(on root: SCNNode) {
        if root.childNode(withName: "htReiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htReiStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softReishiCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addReiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htReiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htReiLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softReishiCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addReiBees(on root: SCNNode) {
        if root.childNode(withName: "htReiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htReiBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softReishiCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addReiDew(on root: SCNNode) {
        if root.childNode(withName: "htReiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htReiDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softReishiCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addReiGrass(on root: SCNNode) {
        if root.childNode(withName: "htReiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htReiGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softReishiCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addReiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htReiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htReiButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softReishiCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addReiStone(on root: SCNNode) {
        if root.childNode(withName: "htReiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htReiStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softReishiCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addReiSoil(on root: SCNNode) {
        if root.childNode(withName: "htReiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htReiSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softReishiCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addReiCloth(on root: SCNNode) {
        if root.childNode(withName: "htReiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htReiCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softReishiCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addReiBase(on root: SCNNode) {
        if root.childNode(withName: "htReiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htReiBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softReishiCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addReiShadow(on root: SCNNode) {
        if root.childNode(withName: "htReiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htReiShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softReishiCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftReishiCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
