import SceneKit
import UIKit

/// Soft HT SoftScreeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScreeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addRkwBlooms(on: root)
        addRkwStems(on: root)
        addRkwLeaves(on: root)
        addRkwBees(on: root)
        addRkwDew(on: root)
        addRkwGrass(on: root)
        addRkwButterfly(on: root)
        addRkwStone(on: root)
        addRkwSoil(on: root)
        addRkwCloth(on: root)
        addRkwBase(on: root)
        addRkwShadow(on: root)
        polishSoftScreeMossCrestMaterials(on: root)
    }

    private static func addRkwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRkwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRkwBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softScreeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRkwStems(on root: SCNNode) {
        if root.childNode(withName: "htRkwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRkwStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softScreeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRkwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRkwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRkwLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softScreeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRkwBees(on root: SCNNode) {
        if root.childNode(withName: "htRkwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRkwBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softScreeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRkwDew(on root: SCNNode) {
        if root.childNode(withName: "htRkwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRkwDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softScreeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRkwGrass(on root: SCNNode) {
        if root.childNode(withName: "htRkwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRkwGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softScreeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRkwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRkwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRkwButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softScreeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRkwStone(on root: SCNNode) {
        if root.childNode(withName: "htRkwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRkwStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softScreeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRkwSoil(on root: SCNNode) {
        if root.childNode(withName: "htRkwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRkwSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softScreeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRkwCloth(on root: SCNNode) {
        if root.childNode(withName: "htRkwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRkwCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softScreeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRkwBase(on root: SCNNode) {
        if root.childNode(withName: "htRkwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRkwBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softScreeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRkwShadow(on root: SCNNode) {
        if root.childNode(withName: "htRkwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRkwShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softScreeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScreeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
