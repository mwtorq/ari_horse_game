import SceneKit
import UIKit

/// Soft HT SoftChocolateTubeCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChocolateTubeCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSqwBlooms(on: root)
        addSqwStems(on: root)
        addSqwLeaves(on: root)
        addSqwBees(on: root)
        addSqwDew(on: root)
        addSqwGrass(on: root)
        addSqwButterfly(on: root)
        addSqwStone(on: root)
        addSqwSoil(on: root)
        addSqwCloth(on: root)
        addSqwBase(on: root)
        addSqwShadow(on: root)
        polishSoftChocolateTubeCrestMaterials(on: root)
    }

    private static func addSqwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSqwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqwBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softChocolateTubeCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSqwStems(on root: SCNNode) {
        if root.childNode(withName: "htSqwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqwStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softChocolateTubeCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSqwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSqwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqwLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softChocolateTubeCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSqwBees(on root: SCNNode) {
        if root.childNode(withName: "htSqwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqwBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softChocolateTubeCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSqwDew(on root: SCNNode) {
        if root.childNode(withName: "htSqwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqwDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softChocolateTubeCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSqwGrass(on root: SCNNode) {
        if root.childNode(withName: "htSqwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqwGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softChocolateTubeCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSqwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSqwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqwButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softChocolateTubeCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSqwStone(on root: SCNNode) {
        if root.childNode(withName: "htSqwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqwStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softChocolateTubeCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSqwSoil(on root: SCNNode) {
        if root.childNode(withName: "htSqwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqwSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softChocolateTubeCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSqwCloth(on root: SCNNode) {
        if root.childNode(withName: "htSqwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqwCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softChocolateTubeCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSqwBase(on root: SCNNode) {
        if root.childNode(withName: "htSqwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqwBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softChocolateTubeCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSqwShadow(on root: SCNNode) {
        if root.childNode(withName: "htSqwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqwShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softChocolateTubeCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChocolateTubeCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
