import SceneKit
import UIKit

/// Soft HT SoftChainFernCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChainFernCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addVxaBlooms(on: root)
        addVxaStems(on: root)
        addVxaLeaves(on: root)
        addVxaBees(on: root)
        addVxaDew(on: root)
        addVxaGrass(on: root)
        addVxaButterfly(on: root)
        addVxaStone(on: root)
        addVxaSoil(on: root)
        addVxaCloth(on: root)
        addVxaBase(on: root)
        addVxaShadow(on: root)
        polishSoftChainFernCrestMaterials(on: root)
    }

    private static func addVxaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htVxaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVxaBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softChainFernCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVxaStems(on root: SCNNode) {
        if root.childNode(withName: "htVxaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVxaStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softChainFernCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVxaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htVxaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVxaLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softChainFernCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addVxaBees(on root: SCNNode) {
        if root.childNode(withName: "htVxaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVxaBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softChainFernCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVxaDew(on root: SCNNode) {
        if root.childNode(withName: "htVxaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVxaDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softChainFernCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addVxaGrass(on root: SCNNode) {
        if root.childNode(withName: "htVxaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVxaGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softChainFernCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addVxaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htVxaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVxaButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softChainFernCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVxaStone(on root: SCNNode) {
        if root.childNode(withName: "htVxaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVxaStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softChainFernCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVxaSoil(on root: SCNNode) {
        if root.childNode(withName: "htVxaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVxaSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softChainFernCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVxaCloth(on root: SCNNode) {
        if root.childNode(withName: "htVxaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVxaCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softChainFernCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVxaBase(on root: SCNNode) {
        if root.childNode(withName: "htVxaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVxaBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softChainFernCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVxaShadow(on root: SCNNode) {
        if root.childNode(withName: "htVxaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVxaShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softChainFernCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChainFernCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
