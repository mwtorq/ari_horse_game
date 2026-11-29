import SceneKit
import UIKit

/// Soft HT SoftFrogPackForgeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFrogPackForgeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFAZBlooms(on: root)
        addFAZStems(on: root)
        addFAZLeaves(on: root)
        addFAZBees(on: root)
        addFAZDew(on: root)
        addFAZGrass(on: root)
        addFAZButterfly(on: root)
        addFAZStone(on: root)
        addFAZSoil(on: root)
        addFAZCloth(on: root)
        addFAZBase(on: root)
        addFAZShadow(on: root)
        polishSoftFrogPackForgeMossCrestMaterials(on: root)
    }

    private static func addFAZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFAZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAZBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softFrogPackForgeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFAZStems(on root: SCNNode) {
        if root.childNode(withName: "htFAZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAZStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softFrogPackForgeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFAZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFAZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAZLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softFrogPackForgeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFAZBees(on root: SCNNode) {
        if root.childNode(withName: "htFAZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAZBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softFrogPackForgeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFAZDew(on root: SCNNode) {
        if root.childNode(withName: "htFAZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAZDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softFrogPackForgeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFAZGrass(on root: SCNNode) {
        if root.childNode(withName: "htFAZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAZGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softFrogPackForgeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFAZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFAZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAZButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softFrogPackForgeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFAZStone(on root: SCNNode) {
        if root.childNode(withName: "htFAZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAZStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softFrogPackForgeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFAZSoil(on root: SCNNode) {
        if root.childNode(withName: "htFAZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAZSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFrogPackForgeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFAZCloth(on root: SCNNode) {
        if root.childNode(withName: "htFAZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAZCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFrogPackForgeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFAZBase(on root: SCNNode) {
        if root.childNode(withName: "htFAZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAZBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFrogPackForgeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFAZShadow(on root: SCNNode) {
        if root.childNode(withName: "htFAZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAZShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFrogPackForgeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFrogPackForgeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
