import SceneKit
import UIKit

/// Soft HT SoftSwordFernCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSwordFernCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSxaBlooms(on: root)
        addSxaStems(on: root)
        addSxaLeaves(on: root)
        addSxaBees(on: root)
        addSxaDew(on: root)
        addSxaGrass(on: root)
        addSxaButterfly(on: root)
        addSxaStone(on: root)
        addSxaSoil(on: root)
        addSxaCloth(on: root)
        addSxaBase(on: root)
        addSxaShadow(on: root)
        polishSoftSwordFernCrestMaterials(on: root)
    }

    private static func addSxaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSxaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSxaBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSwordFernCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSxaStems(on root: SCNNode) {
        if root.childNode(withName: "htSxaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSxaStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSwordFernCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSxaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSxaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSxaLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSwordFernCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSxaBees(on root: SCNNode) {
        if root.childNode(withName: "htSxaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSxaBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSwordFernCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSxaDew(on root: SCNNode) {
        if root.childNode(withName: "htSxaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSxaDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSwordFernCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSxaGrass(on root: SCNNode) {
        if root.childNode(withName: "htSxaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSxaGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSwordFernCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSxaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSxaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSxaButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSwordFernCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSxaStone(on root: SCNNode) {
        if root.childNode(withName: "htSxaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSxaStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSwordFernCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSxaSoil(on root: SCNNode) {
        if root.childNode(withName: "htSxaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSxaSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSwordFernCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSxaCloth(on root: SCNNode) {
        if root.childNode(withName: "htSxaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSxaCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSwordFernCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSxaBase(on root: SCNNode) {
        if root.childNode(withName: "htSxaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSxaBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSwordFernCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSxaShadow(on root: SCNNode) {
        if root.childNode(withName: "htSxaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSxaShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSwordFernCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSwordFernCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
