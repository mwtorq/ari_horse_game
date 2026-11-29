import SceneKit
import UIKit

/// Soft HT SoftHullessBarleyCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHullessBarleyCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addThhBlooms(on: root)
        addThhStems(on: root)
        addThhLeaves(on: root)
        addThhBees(on: root)
        addThhDew(on: root)
        addThhGrass(on: root)
        addThhButterfly(on: root)
        addThhStone(on: root)
        addThhSoil(on: root)
        addThhCloth(on: root)
        addThhBase(on: root)
        addThhShadow(on: root)
        polishSoftHullessBarleyCrestMaterials(on: root)
    }

    private static func addThhBlooms(on root: SCNNode) {
        if root.childNode(withName: "htThhBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThhBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softHullessBarleyCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addThhStems(on root: SCNNode) {
        if root.childNode(withName: "htThhStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThhStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softHullessBarleyCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addThhLeaves(on root: SCNNode) {
        if root.childNode(withName: "htThhLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThhLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softHullessBarleyCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addThhBees(on root: SCNNode) {
        if root.childNode(withName: "htThhBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThhBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softHullessBarleyCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addThhDew(on root: SCNNode) {
        if root.childNode(withName: "htThhDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThhDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softHullessBarleyCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addThhGrass(on root: SCNNode) {
        if root.childNode(withName: "htThhGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThhGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softHullessBarleyCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addThhButterfly(on root: SCNNode) {
        if root.childNode(withName: "htThhButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThhButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softHullessBarleyCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addThhStone(on root: SCNNode) {
        if root.childNode(withName: "htThhStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThhStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softHullessBarleyCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addThhSoil(on root: SCNNode) {
        if root.childNode(withName: "htThhSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThhSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHullessBarleyCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addThhCloth(on root: SCNNode) {
        if root.childNode(withName: "htThhCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThhCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHullessBarleyCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addThhBase(on root: SCNNode) {
        if root.childNode(withName: "htThhBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThhBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHullessBarleyCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addThhShadow(on root: SCNNode) {
        if root.childNode(withName: "htThhShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThhShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHullessBarleyCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHullessBarleyCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
