import SceneKit
import UIKit

/// Soft HT SoftBeechnutGroveMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBeechnutGroveMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addALQBlooms(on: root)
        addALQStems(on: root)
        addALQLeaves(on: root)
        addALQBees(on: root)
        addALQDew(on: root)
        addALQGrass(on: root)
        addALQButterfly(on: root)
        addALQStone(on: root)
        addALQSoil(on: root)
        addALQCloth(on: root)
        addALQBase(on: root)
        addALQShadow(on: root)
        polishSoftBeechnutGroveMossCrestMaterials(on: root)
    }

    private static func addALQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htALQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALQBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBeechnutGroveMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addALQStems(on root: SCNNode) {
        if root.childNode(withName: "htALQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALQStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBeechnutGroveMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addALQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htALQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALQLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBeechnutGroveMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addALQBees(on root: SCNNode) {
        if root.childNode(withName: "htALQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALQBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBeechnutGroveMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addALQDew(on root: SCNNode) {
        if root.childNode(withName: "htALQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALQDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBeechnutGroveMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addALQGrass(on root: SCNNode) {
        if root.childNode(withName: "htALQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALQGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBeechnutGroveMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addALQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htALQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALQButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBeechnutGroveMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addALQStone(on root: SCNNode) {
        if root.childNode(withName: "htALQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALQStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBeechnutGroveMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addALQSoil(on root: SCNNode) {
        if root.childNode(withName: "htALQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALQSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBeechnutGroveMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addALQCloth(on root: SCNNode) {
        if root.childNode(withName: "htALQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALQCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBeechnutGroveMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addALQBase(on root: SCNNode) {
        if root.childNode(withName: "htALQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALQBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBeechnutGroveMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addALQShadow(on root: SCNNode) {
        if root.childNode(withName: "htALQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALQShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBeechnutGroveMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBeechnutGroveMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
