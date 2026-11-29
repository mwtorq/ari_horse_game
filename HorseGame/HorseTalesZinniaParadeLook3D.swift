import SceneKit
import UIKit

/// Soft HT ZinniaParade accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesZinniaParadeLook3D {

    static func applyAll(on root: SCNNode) {
        addZnpBlooms(on: root)
        addZnpStems(on: root)
        addZnpLeaves(on: root)
        addZnpBees(on: root)
        addZnpDew(on: root)
        addZnpGrass(on: root)
        addZnpButterfly(on: root)
        addZnpStone(on: root)
        addZnpSoil(on: root)
        addZnpCloth(on: root)
        addZnpBase(on: root)
        addZnpShadow(on: root)
        polishZinniaParadeMaterials(on: root)
    }

    private static func addZnpBlooms(on root: SCNNode) {
        if root.childNode(withName: "htZnpBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZnpBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.zinniaParadeBloom(index: i)
            b.position = SCNVector3(p.x + -0.7 + Float(i % 4) * 0.12, 0.2, p.z + 0.3 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZnpStems(on root: SCNNode) {
        if root.childNode(withName: "htZnpStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZnpStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.zinniaParadeStem(index: i)
            st.position = SCNVector3(p.x + -0.7 + Float(i % 4) * 0.12, 0.1, p.z + 0.3 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZnpLeaves(on root: SCNNode) {
        if root.childNode(withName: "htZnpLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZnpLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.zinniaParadeLeaf(index: i)
            l.position = SCNVector3(p.x + -0.75 + Float(i) * 0.12, 0.23, p.z + 0.25)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addZnpBees(on root: SCNNode) {
        if root.childNode(withName: "htZnpBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZnpBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.zinniaParadeBee(index: i)
            b.position = SCNVector3(p.x + -0.6 + Float(i) * 0.12, 0.3, p.z + 0.4)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZnpDew(on root: SCNNode) {
        if root.childNode(withName: "htZnpDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZnpDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.zinniaParadeDew(index: i)
            d.position = SCNVector3(p.x + -0.6499999999999999 + Float(i) * 0.08, 0.12, p.z + 0.35)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addZnpGrass(on root: SCNNode) {
        if root.childNode(withName: "htZnpGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZnpGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.zinniaParadeGrass(index: i)
            g.position = SCNVector3(p.x + -0.7999999999999999 + Float(i) * 0.1, 0.22, p.z + 0.19999999999999998)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addZnpButterfly(on root: SCNNode) {
        if root.childNode(withName: "htZnpButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZnpButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.zinniaParadeButterfly(index: i)
            b.position = SCNVector3(p.x + -0.5499999999999999 + Float(i) * 0.2, 0.36, p.z + 0.44999999999999996)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZnpStone(on root: SCNNode) {
        if root.childNode(withName: "htZnpStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZnpStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.zinniaParadeStone(index: i)
            st.position = SCNVector3(p.x + -0.85 + Float(i) * 0.18, 0.05, p.z + 0.44999999999999996)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZnpSoil(on root: SCNNode) {
        if root.childNode(withName: "htZnpSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZnpSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let so = GeometryKit3D.zinniaParadeSoil()
        so.position = SCNVector3(p.x + -0.5499999999999999, 0.03, p.z + 0.35)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addZnpCloth(on root: SCNNode) {
        if root.childNode(withName: "htZnpCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZnpCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let c = GeometryKit3D.zinniaParadeCloth()
        c.position = SCNVector3(p.x + -0.5499999999999999, 0.04, p.z + 0.35)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addZnpBase(on root: SCNNode) {
        if root.childNode(withName: "htZnpBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZnpBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let b = GeometryKit3D.zinniaParadeBase()
        b.position = SCNVector3(p.x + -0.5499999999999999, 0.01, p.z + 0.35)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addZnpShadow(on root: SCNNode) {
        if root.childNode(withName: "htZnpShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZnpShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let sh = GeometryKit3D.zinniaParadeShadow()
        sh.position = SCNVector3(p.x + -0.5499999999999999, 0.005, p.z + 0.35)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishZinniaParadeMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
