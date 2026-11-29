import SceneKit
import UIKit

/// Soft HT SoftLecideaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLecideaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTgwBlooms(on: root)
        addTgwStems(on: root)
        addTgwLeaves(on: root)
        addTgwBees(on: root)
        addTgwDew(on: root)
        addTgwGrass(on: root)
        addTgwButterfly(on: root)
        addTgwStone(on: root)
        addTgwSoil(on: root)
        addTgwCloth(on: root)
        addTgwBase(on: root)
        addTgwShadow(on: root)
        polishSoftLecideaCrestMaterials(on: root)
    }

    private static func addTgwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTgwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTgwBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softLecideaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTgwStems(on root: SCNNode) {
        if root.childNode(withName: "htTgwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTgwStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softLecideaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTgwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTgwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTgwLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softLecideaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTgwBees(on root: SCNNode) {
        if root.childNode(withName: "htTgwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTgwBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softLecideaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTgwDew(on root: SCNNode) {
        if root.childNode(withName: "htTgwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTgwDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softLecideaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTgwGrass(on root: SCNNode) {
        if root.childNode(withName: "htTgwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTgwGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softLecideaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTgwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTgwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTgwButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softLecideaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTgwStone(on root: SCNNode) {
        if root.childNode(withName: "htTgwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTgwStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softLecideaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTgwSoil(on root: SCNNode) {
        if root.childNode(withName: "htTgwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTgwSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLecideaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTgwCloth(on root: SCNNode) {
        if root.childNode(withName: "htTgwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTgwCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLecideaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTgwBase(on root: SCNNode) {
        if root.childNode(withName: "htTgwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTgwBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLecideaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTgwShadow(on root: SCNNode) {
        if root.childNode(withName: "htTgwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTgwShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLecideaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLecideaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
