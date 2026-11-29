import SceneKit
import UIKit

/// Soft HT SoftThymeCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftThymeCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addThzBlooms(on: root)
        addThzStems(on: root)
        addThzLeaves(on: root)
        addThzBees(on: root)
        addThzDew(on: root)
        addThzGrass(on: root)
        addThzButterfly(on: root)
        addThzStone(on: root)
        addThzSoil(on: root)
        addThzCloth(on: root)
        addThzBase(on: root)
        addThzShadow(on: root)
        polishSoftThymeCrestMaterials(on: root)
    }

    private static func addThzBlooms(on root: SCNNode) {
        if root.childNode(withName: "htThzBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThzBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softThymeCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addThzStems(on root: SCNNode) {
        if root.childNode(withName: "htThzStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThzStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softThymeCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addThzLeaves(on root: SCNNode) {
        if root.childNode(withName: "htThzLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThzLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softThymeCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addThzBees(on root: SCNNode) {
        if root.childNode(withName: "htThzBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThzBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softThymeCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addThzDew(on root: SCNNode) {
        if root.childNode(withName: "htThzDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThzDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softThymeCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addThzGrass(on root: SCNNode) {
        if root.childNode(withName: "htThzGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThzGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softThymeCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addThzButterfly(on root: SCNNode) {
        if root.childNode(withName: "htThzButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThzButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softThymeCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addThzStone(on root: SCNNode) {
        if root.childNode(withName: "htThzStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThzStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softThymeCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addThzSoil(on root: SCNNode) {
        if root.childNode(withName: "htThzSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThzSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softThymeCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addThzCloth(on root: SCNNode) {
        if root.childNode(withName: "htThzCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThzCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softThymeCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addThzBase(on root: SCNNode) {
        if root.childNode(withName: "htThzBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThzBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softThymeCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addThzShadow(on root: SCNNode) {
        if root.childNode(withName: "htThzShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThzShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softThymeCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftThymeCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
