import SceneKit
import UIKit

/// Soft HT SoftLeafyJellyCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLeafyJellyCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJawBlooms(on: root)
        addJawStems(on: root)
        addJawLeaves(on: root)
        addJawBees(on: root)
        addJawDew(on: root)
        addJawGrass(on: root)
        addJawButterfly(on: root)
        addJawStone(on: root)
        addJawSoil(on: root)
        addJawCloth(on: root)
        addJawBase(on: root)
        addJawShadow(on: root)
        polishSoftLeafyJellyCrestMaterials(on: root)
    }

    private static func addJawBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJawBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJawBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softLeafyJellyCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJawStems(on root: SCNNode) {
        if root.childNode(withName: "htJawStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJawStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softLeafyJellyCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJawLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJawLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJawLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softLeafyJellyCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJawBees(on root: SCNNode) {
        if root.childNode(withName: "htJawBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJawBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softLeafyJellyCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJawDew(on root: SCNNode) {
        if root.childNode(withName: "htJawDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJawDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softLeafyJellyCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJawGrass(on root: SCNNode) {
        if root.childNode(withName: "htJawGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJawGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softLeafyJellyCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJawButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJawButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJawButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softLeafyJellyCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJawStone(on root: SCNNode) {
        if root.childNode(withName: "htJawStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJawStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softLeafyJellyCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJawSoil(on root: SCNNode) {
        if root.childNode(withName: "htJawSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJawSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLeafyJellyCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJawCloth(on root: SCNNode) {
        if root.childNode(withName: "htJawCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJawCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLeafyJellyCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJawBase(on root: SCNNode) {
        if root.childNode(withName: "htJawBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJawBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLeafyJellyCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJawShadow(on root: SCNNode) {
        if root.childNode(withName: "htJawShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJawShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLeafyJellyCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLeafyJellyCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
