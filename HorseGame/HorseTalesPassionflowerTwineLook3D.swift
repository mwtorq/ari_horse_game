import SceneKit
import UIKit

/// Soft HT PassionflowerTwine accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesPassionflowerTwineLook3D {

    static func applyAll(on root: SCNNode) {
        addPasBlooms(on: root)
        addPasStems(on: root)
        addPasLeaves(on: root)
        addPasBees(on: root)
        addPasDew(on: root)
        addPasGrass(on: root)
        addPasButterfly(on: root)
        addPasStone(on: root)
        addPasSoil(on: root)
        addPasCloth(on: root)
        addPasBase(on: root)
        addPasShadow(on: root)
        polishPassionflowerTwineMaterials(on: root)
    }

    private static func addPasBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPasBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPasBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.passionflowerTwineBloom(index: i)
            b.position = SCNVector3(p.x + -0.4 + Float(i % 4) * 0.12, 0.3, p.z + 1.1 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPasStems(on root: SCNNode) {
        if root.childNode(withName: "htPasStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPasStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let s = GeometryKit3D.passionflowerTwineStem(index: i)
            s.position = SCNVector3(p.x + -0.4 + Float(i % 4) * 0.12, 0.15, p.z + 1.1 + Float(i / 4) * 0.12)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addPasLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPasLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPasLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.passionflowerTwineLeaf(index: i)
            l.position = SCNVector3(p.x + -0.45 + Float(i) * 0.12, 0.1, p.z + 1.05)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPasBees(on root: SCNNode) {
        if root.childNode(withName: "htPasBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPasBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.passionflowerTwineBee(index: i)
            b.position = SCNVector3(p.x + -0.30000000000000004 + Float(i) * 0.12, 0.45, p.z + 1.2000000000000002)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPasDew(on root: SCNNode) {
        if root.childNode(withName: "htPasDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPasDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.passionflowerTwineDew(index: i)
            d.position = SCNVector3(p.x + -0.35000000000000003 + Float(i) * 0.08, 0.24, p.z + 1.1500000000000001)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPasGrass(on root: SCNNode) {
        if root.childNode(withName: "htPasGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPasGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.passionflowerTwineGrass(index: i)
            g.position = SCNVector3(p.x + -0.5 + Float(i) * 0.1, 0.1, p.z + 1.0)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPasButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPasButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPasButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.passionflowerTwineButterfly(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.2, 0.5, p.z + 1.25)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPasStone(on root: SCNNode) {
        if root.childNode(withName: "htPasStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPasStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let s = GeometryKit3D.passionflowerTwineStone(index: i)
            s.position = SCNVector3(p.x + -0.55 + Float(i) * 0.18, 0.05, p.z + 1.25)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addPasSoil(on root: SCNNode) {
        if root.childNode(withName: "htPasSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPasSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let s = GeometryKit3D.passionflowerTwineSoil()
        s.position = SCNVector3(p.x + -0.25, 0.03, p.z + 1.1500000000000001)
        group.addChildNode(s)
        root.addChildNode(group)
    }
    private static func addPasCloth(on root: SCNNode) {
        if root.childNode(withName: "htPasCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPasCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let c = GeometryKit3D.passionflowerTwineCloth()
        c.position = SCNVector3(p.x + -0.25, 0.04, p.z + 1.1500000000000001)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addPasBase(on root: SCNNode) {
        if root.childNode(withName: "htPasBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPasBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let b = GeometryKit3D.passionflowerTwineBase()
        b.position = SCNVector3(p.x + -0.25, 0.01, p.z + 1.1500000000000001)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addPasShadow(on root: SCNNode) {
        if root.childNode(withName: "htPasShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPasShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let sh = GeometryKit3D.passionflowerTwineShadow()
        sh.position = SCNVector3(p.x + -0.25, 0.005, p.z + 1.1500000000000001)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishPassionflowerTwineMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
