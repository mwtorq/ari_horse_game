import SceneKit
import UIKit

/// Soft HT SoftButterBoleteCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftButterBoleteCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBudBlooms(on: root)
        addBudStems(on: root)
        addBudLeaves(on: root)
        addBudBees(on: root)
        addBudDew(on: root)
        addBudGrass(on: root)
        addBudButterfly(on: root)
        addBudStone(on: root)
        addBudSoil(on: root)
        addBudCloth(on: root)
        addBudBase(on: root)
        addBudShadow(on: root)
        polishSoftButterBoleteCrestMaterials(on: root)
    }

    private static func addBudBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBudBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBudBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softButterBoleteCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBudStems(on root: SCNNode) {
        if root.childNode(withName: "htBudStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBudStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softButterBoleteCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBudLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBudLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBudLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softButterBoleteCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBudBees(on root: SCNNode) {
        if root.childNode(withName: "htBudBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBudBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softButterBoleteCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBudDew(on root: SCNNode) {
        if root.childNode(withName: "htBudDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBudDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softButterBoleteCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBudGrass(on root: SCNNode) {
        if root.childNode(withName: "htBudGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBudGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softButterBoleteCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBudButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBudButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBudButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softButterBoleteCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBudStone(on root: SCNNode) {
        if root.childNode(withName: "htBudStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBudStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softButterBoleteCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBudSoil(on root: SCNNode) {
        if root.childNode(withName: "htBudSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBudSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softButterBoleteCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBudCloth(on root: SCNNode) {
        if root.childNode(withName: "htBudCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBudCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softButterBoleteCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBudBase(on root: SCNNode) {
        if root.childNode(withName: "htBudBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBudBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softButterBoleteCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBudShadow(on root: SCNNode) {
        if root.childNode(withName: "htBudShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBudShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softButterBoleteCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftButterBoleteCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
