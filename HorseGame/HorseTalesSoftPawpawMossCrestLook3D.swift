import SceneKit
import UIKit

/// Soft HT SoftPawpawMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPawpawMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addQowBlooms(on: root)
        addQowStems(on: root)
        addQowLeaves(on: root)
        addQowBees(on: root)
        addQowDew(on: root)
        addQowGrass(on: root)
        addQowButterfly(on: root)
        addQowStone(on: root)
        addQowSoil(on: root)
        addQowCloth(on: root)
        addQowBase(on: root)
        addQowShadow(on: root)
        polishSoftPawpawMossCrestMaterials(on: root)
    }

    private static func addQowBlooms(on root: SCNNode) {
        if root.childNode(withName: "htQowBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQowBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softPawpawMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQowStems(on root: SCNNode) {
        if root.childNode(withName: "htQowStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQowStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softPawpawMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQowLeaves(on root: SCNNode) {
        if root.childNode(withName: "htQowLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQowLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softPawpawMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addQowBees(on root: SCNNode) {
        if root.childNode(withName: "htQowBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQowBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softPawpawMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQowDew(on root: SCNNode) {
        if root.childNode(withName: "htQowDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQowDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softPawpawMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addQowGrass(on root: SCNNode) {
        if root.childNode(withName: "htQowGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQowGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softPawpawMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addQowButterfly(on root: SCNNode) {
        if root.childNode(withName: "htQowButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQowButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softPawpawMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQowStone(on root: SCNNode) {
        if root.childNode(withName: "htQowStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQowStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softPawpawMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQowSoil(on root: SCNNode) {
        if root.childNode(withName: "htQowSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQowSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPawpawMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQowCloth(on root: SCNNode) {
        if root.childNode(withName: "htQowCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQowCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPawpawMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQowBase(on root: SCNNode) {
        if root.childNode(withName: "htQowBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQowBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPawpawMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQowShadow(on root: SCNNode) {
        if root.childNode(withName: "htQowShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQowShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPawpawMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPawpawMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
