import SceneKit
import UIKit

/// Soft HT SoftForgeTongsMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftForgeTongsMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDibBlooms(on: root)
        addDibStems(on: root)
        addDibLeaves(on: root)
        addDibBees(on: root)
        addDibDew(on: root)
        addDibGrass(on: root)
        addDibButterfly(on: root)
        addDibStone(on: root)
        addDibSoil(on: root)
        addDibCloth(on: root)
        addDibBase(on: root)
        addDibShadow(on: root)
        polishSoftForgeTongsMossCrestMaterials(on: root)
    }

    private static func addDibBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDibBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDibBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softForgeTongsMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDibStems(on root: SCNNode) {
        if root.childNode(withName: "htDibStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDibStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softForgeTongsMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDibLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDibLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDibLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softForgeTongsMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDibBees(on root: SCNNode) {
        if root.childNode(withName: "htDibBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDibBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softForgeTongsMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDibDew(on root: SCNNode) {
        if root.childNode(withName: "htDibDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDibDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softForgeTongsMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDibGrass(on root: SCNNode) {
        if root.childNode(withName: "htDibGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDibGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softForgeTongsMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDibButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDibButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDibButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softForgeTongsMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDibStone(on root: SCNNode) {
        if root.childNode(withName: "htDibStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDibStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softForgeTongsMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDibSoil(on root: SCNNode) {
        if root.childNode(withName: "htDibSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDibSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softForgeTongsMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDibCloth(on root: SCNNode) {
        if root.childNode(withName: "htDibCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDibCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softForgeTongsMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDibBase(on root: SCNNode) {
        if root.childNode(withName: "htDibBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDibBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softForgeTongsMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDibShadow(on root: SCNNode) {
        if root.childNode(withName: "htDibShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDibShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softForgeTongsMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftForgeTongsMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
