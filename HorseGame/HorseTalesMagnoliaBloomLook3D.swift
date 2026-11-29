import SceneKit
import UIKit

/// Soft HT MagnoliaBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesMagnoliaBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addMagBlooms(on: root)
        addMagStems(on: root)
        addMagLeaves(on: root)
        addMagBees(on: root)
        addMagDew(on: root)
        addMagGrass(on: root)
        addMagButterfly(on: root)
        addMagStone(on: root)
        addMagSoil(on: root)
        addMagCloth(on: root)
        addMagBase(on: root)
        addMagShadow(on: root)
        polishMagnoliaBloomMaterials(on: root)
    }

    private static func addMagBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMagBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMagBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.magnoliaBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.6 + Float(i % 4) * 0.12, 0.22, p.z + 0.8 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMagStems(on root: SCNNode) {
        if root.childNode(withName: "htMagStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMagStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let s = GeometryKit3D.magnoliaBloomStem(index: i)
            s.position = SCNVector3(p.x + -0.6 + Float(i % 4) * 0.12, 0.1, p.z + 0.8 + Float(i / 4) * 0.12)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addMagLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMagLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMagLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.magnoliaBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.65 + Float(i) * 0.12, 0.08, p.z + 0.75)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMagBees(on root: SCNNode) {
        if root.childNode(withName: "htMagBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMagBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.magnoliaBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.5 + Float(i) * 0.12, 0.36, p.z + 0.9)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMagDew(on root: SCNNode) {
        if root.childNode(withName: "htMagDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMagDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.magnoliaBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.5499999999999999 + Float(i) * 0.08, 0.18, p.z + 0.8500000000000001)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMagGrass(on root: SCNNode) {
        if root.childNode(withName: "htMagGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMagGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.magnoliaBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.7 + Float(i) * 0.1, 0.1, p.z + 0.7000000000000001)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMagButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMagButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMagButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.magnoliaBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.44999999999999996 + Float(i) * 0.2, 0.42, p.z + 0.9500000000000001)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMagStone(on root: SCNNode) {
        if root.childNode(withName: "htMagStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMagStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let s = GeometryKit3D.magnoliaBloomStone(index: i)
            s.position = SCNVector3(p.x + -0.75 + Float(i) * 0.18, 0.05, p.z + 0.9500000000000001)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addMagSoil(on root: SCNNode) {
        if root.childNode(withName: "htMagSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMagSoil"
        let p = WorldCoords3D.place(.forest)
        let s = GeometryKit3D.magnoliaBloomSoil()
        s.position = SCNVector3(p.x + -0.44999999999999996, 0.03, p.z + 0.8500000000000001)
        group.addChildNode(s)
        root.addChildNode(group)
    }
    private static func addMagCloth(on root: SCNNode) {
        if root.childNode(withName: "htMagCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMagCloth"
        let p = WorldCoords3D.place(.forest)
        let c = GeometryKit3D.magnoliaBloomCloth()
        c.position = SCNVector3(p.x + -0.44999999999999996, 0.04, p.z + 0.8500000000000001)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addMagBase(on root: SCNNode) {
        if root.childNode(withName: "htMagBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMagBase"
        let p = WorldCoords3D.place(.forest)
        let b = GeometryKit3D.magnoliaBloomBase()
        b.position = SCNVector3(p.x + -0.44999999999999996, 0.01, p.z + 0.8500000000000001)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addMagShadow(on root: SCNNode) {
        if root.childNode(withName: "htMagShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMagShadow"
        let p = WorldCoords3D.place(.forest)
        let sh = GeometryKit3D.magnoliaBloomShadow()
        sh.position = SCNVector3(p.x + -0.44999999999999996, 0.005, p.z + 0.8500000000000001)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishMagnoliaBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
