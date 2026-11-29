import SceneKit
import UIKit

/// Soft HT SoftDaikonRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDaikonRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAJEBlooms(on: root)
        addAJEStems(on: root)
        addAJELeaves(on: root)
        addAJEBees(on: root)
        addAJEDew(on: root)
        addAJEGrass(on: root)
        addAJEButterfly(on: root)
        addAJEStone(on: root)
        addAJESoil(on: root)
        addAJECloth(on: root)
        addAJEBase(on: root)
        addAJEShadow(on: root)
        polishSoftDaikonRowMossCrestMaterials(on: root)
    }

    private static func addAJEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAJEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJEBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softDaikonRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAJEStems(on root: SCNNode) {
        if root.childNode(withName: "htAJEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJEStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softDaikonRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAJELeaves(on root: SCNNode) {
        if root.childNode(withName: "htAJELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJELeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softDaikonRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAJEBees(on root: SCNNode) {
        if root.childNode(withName: "htAJEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJEBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softDaikonRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAJEDew(on root: SCNNode) {
        if root.childNode(withName: "htAJEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJEDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softDaikonRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAJEGrass(on root: SCNNode) {
        if root.childNode(withName: "htAJEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJEGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softDaikonRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAJEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAJEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJEButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softDaikonRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAJEStone(on root: SCNNode) {
        if root.childNode(withName: "htAJEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJEStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softDaikonRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAJESoil(on root: SCNNode) {
        if root.childNode(withName: "htAJESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJESoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDaikonRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAJECloth(on root: SCNNode) {
        if root.childNode(withName: "htAJECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJECloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDaikonRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAJEBase(on root: SCNNode) {
        if root.childNode(withName: "htAJEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJEBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDaikonRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAJEShadow(on root: SCNNode) {
        if root.childNode(withName: "htAJEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJEShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDaikonRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDaikonRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
