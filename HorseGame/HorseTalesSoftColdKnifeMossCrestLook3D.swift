import SceneKit
import UIKit

/// Soft HT SoftColdKnifeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftColdKnifeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addESOBlooms(on: root)
        addESOStems(on: root)
        addESOLeaves(on: root)
        addESOBees(on: root)
        addESODew(on: root)
        addESOGrass(on: root)
        addESOButterfly(on: root)
        addESOStone(on: root)
        addESOSoil(on: root)
        addESOCloth(on: root)
        addESOBase(on: root)
        addESOShadow(on: root)
        polishSoftColdKnifeMossCrestMaterials(on: root)
    }

    private static func addESOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htESOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESOBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softColdKnifeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addESOStems(on root: SCNNode) {
        if root.childNode(withName: "htESOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESOStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softColdKnifeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addESOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htESOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESOLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softColdKnifeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addESOBees(on root: SCNNode) {
        if root.childNode(withName: "htESOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESOBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softColdKnifeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addESODew(on root: SCNNode) {
        if root.childNode(withName: "htESODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESODew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softColdKnifeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addESOGrass(on root: SCNNode) {
        if root.childNode(withName: "htESOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESOGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softColdKnifeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addESOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htESOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESOButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softColdKnifeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addESOStone(on root: SCNNode) {
        if root.childNode(withName: "htESOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESOStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softColdKnifeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addESOSoil(on root: SCNNode) {
        if root.childNode(withName: "htESOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESOSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softColdKnifeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addESOCloth(on root: SCNNode) {
        if root.childNode(withName: "htESOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESOCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softColdKnifeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addESOBase(on root: SCNNode) {
        if root.childNode(withName: "htESOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESOBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softColdKnifeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addESOShadow(on root: SCNNode) {
        if root.childNode(withName: "htESOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESOShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softColdKnifeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftColdKnifeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
