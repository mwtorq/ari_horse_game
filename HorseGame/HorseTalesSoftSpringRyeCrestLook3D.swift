import SceneKit
import UIKit

/// Soft HT SoftSpringRyeCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpringRyeCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addVhhBlooms(on: root)
        addVhhStems(on: root)
        addVhhLeaves(on: root)
        addVhhBees(on: root)
        addVhhDew(on: root)
        addVhhGrass(on: root)
        addVhhButterfly(on: root)
        addVhhStone(on: root)
        addVhhSoil(on: root)
        addVhhCloth(on: root)
        addVhhBase(on: root)
        addVhhShadow(on: root)
        polishSoftSpringRyeCrestMaterials(on: root)
    }

    private static func addVhhBlooms(on root: SCNNode) {
        if root.childNode(withName: "htVhhBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVhhBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpringRyeCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVhhStems(on root: SCNNode) {
        if root.childNode(withName: "htVhhStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVhhStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpringRyeCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVhhLeaves(on root: SCNNode) {
        if root.childNode(withName: "htVhhLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVhhLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpringRyeCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addVhhBees(on root: SCNNode) {
        if root.childNode(withName: "htVhhBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVhhBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpringRyeCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVhhDew(on root: SCNNode) {
        if root.childNode(withName: "htVhhDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVhhDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpringRyeCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addVhhGrass(on root: SCNNode) {
        if root.childNode(withName: "htVhhGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVhhGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpringRyeCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addVhhButterfly(on root: SCNNode) {
        if root.childNode(withName: "htVhhButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVhhButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpringRyeCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVhhStone(on root: SCNNode) {
        if root.childNode(withName: "htVhhStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVhhStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpringRyeCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVhhSoil(on root: SCNNode) {
        if root.childNode(withName: "htVhhSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVhhSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSpringRyeCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVhhCloth(on root: SCNNode) {
        if root.childNode(withName: "htVhhCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVhhCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSpringRyeCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVhhBase(on root: SCNNode) {
        if root.childNode(withName: "htVhhBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVhhBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSpringRyeCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVhhShadow(on root: SCNNode) {
        if root.childNode(withName: "htVhhShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVhhShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSpringRyeCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpringRyeCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
