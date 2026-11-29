import SceneKit
import UIKit

/// Soft HT SquashMound accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSquashMoundLook3D {

    static func applyAll(on root: SCNNode) {
        addSquBlooms(on: root)
        addSquStems(on: root)
        addSquLeaves(on: root)
        addSquBees(on: root)
        addSquDew(on: root)
        addSquGrass(on: root)
        addSquButterfly(on: root)
        addSquStone(on: root)
        addSquSoil(on: root)
        addSquCloth(on: root)
        addSquBase(on: root)
        addSquShadow(on: root)
        polishSquashMoundMaterials(on: root)
    }

    private static func addSquBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSquBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSquBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.squashMoundBloom(index: i)
            b.position = SCNVector3(p.x + 0.5 + Float(i % 4) * 0.12, 0.15, p.z + -1.1 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSquStems(on root: SCNNode) {
        if root.childNode(withName: "htSquStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSquStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let s = GeometryKit3D.squashMoundStem(index: i)
            s.position = SCNVector3(p.x + 0.5 + Float(i % 4) * 0.12, 0.075, p.z + -1.1 + Float(i / 4) * 0.12)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addSquLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSquLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSquLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.squashMoundLeaf(index: i)
            l.position = SCNVector3(p.x + 0.45 + Float(i) * 0.12, 0.1, p.z + -1.1500000000000001)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSquBees(on root: SCNNode) {
        if root.childNode(withName: "htSquBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSquBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.squashMoundBee(index: i)
            b.position = SCNVector3(p.x + 0.6 + Float(i) * 0.12, 0.3, p.z + -1.0)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSquDew(on root: SCNNode) {
        if root.childNode(withName: "htSquDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSquDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.squashMoundDew(index: i)
            d.position = SCNVector3(p.x + 0.55 + Float(i) * 0.08, 0.13, p.z + -1.05)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSquGrass(on root: SCNNode) {
        if root.childNode(withName: "htSquGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSquGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.squashMoundGrass(index: i)
            g.position = SCNVector3(p.x + 0.4 + Float(i) * 0.1, 0.1, p.z + -1.2000000000000002)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSquButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSquButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSquButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.squashMoundButterfly(index: i)
            b.position = SCNVector3(p.x + 0.65 + Float(i) * 0.2, 0.35, p.z + -0.9500000000000001)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSquStone(on root: SCNNode) {
        if root.childNode(withName: "htSquStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSquStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let s = GeometryKit3D.squashMoundStone(index: i)
            s.position = SCNVector3(p.x + 0.35 + Float(i) * 0.18, 0.05, p.z + -0.9500000000000001)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addSquSoil(on root: SCNNode) {
        if root.childNode(withName: "htSquSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSquSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let s = GeometryKit3D.squashMoundSoil()
        s.position = SCNVector3(p.x + 0.65, 0.03, p.z + -1.05)
        group.addChildNode(s)
        root.addChildNode(group)
    }
    private static func addSquCloth(on root: SCNNode) {
        if root.childNode(withName: "htSquCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSquCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let c = GeometryKit3D.squashMoundCloth()
        c.position = SCNVector3(p.x + 0.65, 0.04, p.z + -1.05)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addSquBase(on root: SCNNode) {
        if root.childNode(withName: "htSquBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSquBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let b = GeometryKit3D.squashMoundBase()
        b.position = SCNVector3(p.x + 0.65, 0.01, p.z + -1.05)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addSquShadow(on root: SCNNode) {
        if root.childNode(withName: "htSquShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSquShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let sh = GeometryKit3D.squashMoundShadow()
        sh.position = SCNVector3(p.x + 0.65, 0.005, p.z + -1.05)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishSquashMoundMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
