import SceneKit
import UIKit

/// Soft HT SoftRockPhosphateMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRockPhosphateMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDQQBlooms(on: root)
        addDQQStems(on: root)
        addDQQLeaves(on: root)
        addDQQBees(on: root)
        addDQQDew(on: root)
        addDQQGrass(on: root)
        addDQQButterfly(on: root)
        addDQQStone(on: root)
        addDQQSoil(on: root)
        addDQQCloth(on: root)
        addDQQBase(on: root)
        addDQQShadow(on: root)
        polishSoftRockPhosphateMossCrestMaterials(on: root)
    }

    private static func addDQQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDQQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQQBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softRockPhosphateMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDQQStems(on root: SCNNode) {
        if root.childNode(withName: "htDQQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQQStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softRockPhosphateMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDQQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDQQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQQLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softRockPhosphateMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDQQBees(on root: SCNNode) {
        if root.childNode(withName: "htDQQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQQBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softRockPhosphateMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDQQDew(on root: SCNNode) {
        if root.childNode(withName: "htDQQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQQDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softRockPhosphateMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDQQGrass(on root: SCNNode) {
        if root.childNode(withName: "htDQQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQQGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softRockPhosphateMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDQQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDQQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQQButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softRockPhosphateMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDQQStone(on root: SCNNode) {
        if root.childNode(withName: "htDQQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQQStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softRockPhosphateMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDQQSoil(on root: SCNNode) {
        if root.childNode(withName: "htDQQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQQSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRockPhosphateMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDQQCloth(on root: SCNNode) {
        if root.childNode(withName: "htDQQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQQCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRockPhosphateMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDQQBase(on root: SCNNode) {
        if root.childNode(withName: "htDQQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQQBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRockPhosphateMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDQQShadow(on root: SCNNode) {
        if root.childNode(withName: "htDQQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQQShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRockPhosphateMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRockPhosphateMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
