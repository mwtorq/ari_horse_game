import SceneKit
import UIKit

/// Soft HT SoftCavalettiPoleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCavalettiPoleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAYQBlooms(on: root)
        addAYQStems(on: root)
        addAYQLeaves(on: root)
        addAYQBees(on: root)
        addAYQDew(on: root)
        addAYQGrass(on: root)
        addAYQButterfly(on: root)
        addAYQStone(on: root)
        addAYQSoil(on: root)
        addAYQCloth(on: root)
        addAYQBase(on: root)
        addAYQShadow(on: root)
        polishSoftCavalettiPoleMossCrestMaterials(on: root)
    }

    private static func addAYQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAYQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYQBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCavalettiPoleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAYQStems(on root: SCNNode) {
        if root.childNode(withName: "htAYQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYQStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCavalettiPoleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAYQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAYQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYQLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCavalettiPoleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAYQBees(on root: SCNNode) {
        if root.childNode(withName: "htAYQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYQBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCavalettiPoleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAYQDew(on root: SCNNode) {
        if root.childNode(withName: "htAYQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYQDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCavalettiPoleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAYQGrass(on root: SCNNode) {
        if root.childNode(withName: "htAYQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYQGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCavalettiPoleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAYQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAYQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYQButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCavalettiPoleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAYQStone(on root: SCNNode) {
        if root.childNode(withName: "htAYQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYQStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCavalettiPoleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAYQSoil(on root: SCNNode) {
        if root.childNode(withName: "htAYQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYQSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCavalettiPoleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAYQCloth(on root: SCNNode) {
        if root.childNode(withName: "htAYQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYQCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCavalettiPoleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAYQBase(on root: SCNNode) {
        if root.childNode(withName: "htAYQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYQBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCavalettiPoleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAYQShadow(on root: SCNNode) {
        if root.childNode(withName: "htAYQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYQShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCavalettiPoleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCavalettiPoleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
