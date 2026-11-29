import SceneKit
import UIKit

/// Soft HT SoftLadyFernCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLadyFernCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addLxaBlooms(on: root)
        addLxaStems(on: root)
        addLxaLeaves(on: root)
        addLxaBees(on: root)
        addLxaDew(on: root)
        addLxaGrass(on: root)
        addLxaButterfly(on: root)
        addLxaStone(on: root)
        addLxaSoil(on: root)
        addLxaCloth(on: root)
        addLxaBase(on: root)
        addLxaShadow(on: root)
        polishSoftLadyFernCrestMaterials(on: root)
    }

    private static func addLxaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLxaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLxaBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softLadyFernCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLxaStems(on root: SCNNode) {
        if root.childNode(withName: "htLxaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLxaStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softLadyFernCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLxaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLxaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLxaLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softLadyFernCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLxaBees(on root: SCNNode) {
        if root.childNode(withName: "htLxaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLxaBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softLadyFernCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLxaDew(on root: SCNNode) {
        if root.childNode(withName: "htLxaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLxaDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softLadyFernCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLxaGrass(on root: SCNNode) {
        if root.childNode(withName: "htLxaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLxaGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softLadyFernCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLxaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLxaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLxaButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softLadyFernCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLxaStone(on root: SCNNode) {
        if root.childNode(withName: "htLxaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLxaStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softLadyFernCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLxaSoil(on root: SCNNode) {
        if root.childNode(withName: "htLxaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLxaSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLadyFernCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLxaCloth(on root: SCNNode) {
        if root.childNode(withName: "htLxaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLxaCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLadyFernCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLxaBase(on root: SCNNode) {
        if root.childNode(withName: "htLxaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLxaBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLadyFernCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLxaShadow(on root: SCNNode) {
        if root.childNode(withName: "htLxaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLxaShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLadyFernCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLadyFernCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
