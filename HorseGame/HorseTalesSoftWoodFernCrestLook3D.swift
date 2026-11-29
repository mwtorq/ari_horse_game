import SceneKit
import UIKit

/// Soft HT SoftWoodFernCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWoodFernCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addWxaBlooms(on: root)
        addWxaStems(on: root)
        addWxaLeaves(on: root)
        addWxaBees(on: root)
        addWxaDew(on: root)
        addWxaGrass(on: root)
        addWxaButterfly(on: root)
        addWxaStone(on: root)
        addWxaSoil(on: root)
        addWxaCloth(on: root)
        addWxaBase(on: root)
        addWxaShadow(on: root)
        polishSoftWoodFernCrestMaterials(on: root)
    }

    private static func addWxaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWxaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWxaBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softWoodFernCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWxaStems(on root: SCNNode) {
        if root.childNode(withName: "htWxaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWxaStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softWoodFernCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWxaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWxaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWxaLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softWoodFernCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWxaBees(on root: SCNNode) {
        if root.childNode(withName: "htWxaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWxaBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softWoodFernCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWxaDew(on root: SCNNode) {
        if root.childNode(withName: "htWxaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWxaDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softWoodFernCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWxaGrass(on root: SCNNode) {
        if root.childNode(withName: "htWxaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWxaGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softWoodFernCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWxaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWxaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWxaButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softWoodFernCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWxaStone(on root: SCNNode) {
        if root.childNode(withName: "htWxaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWxaStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softWoodFernCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWxaSoil(on root: SCNNode) {
        if root.childNode(withName: "htWxaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWxaSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWoodFernCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWxaCloth(on root: SCNNode) {
        if root.childNode(withName: "htWxaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWxaCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWoodFernCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWxaBase(on root: SCNNode) {
        if root.childNode(withName: "htWxaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWxaBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWoodFernCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWxaShadow(on root: SCNNode) {
        if root.childNode(withName: "htWxaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWxaShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWoodFernCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWoodFernCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
