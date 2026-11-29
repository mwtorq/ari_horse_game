import SceneKit
import UIKit

/// Soft HT AniseHyssop accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesAniseHyssopLook3D {

    static func applyAll(on root: SCNNode) {
        addAhyBlooms(on: root)
        addAhyStems(on: root)
        addAhyLeaves(on: root)
        addAhyBees(on: root)
        addAhyDew(on: root)
        addAhyGrass(on: root)
        addAhyButterfly(on: root)
        addAhyStone(on: root)
        addAhySoil(on: root)
        addAhyCloth(on: root)
        addAhyBase(on: root)
        addAhyShadow(on: root)
        polishAniseHyssopMaterials(on: root)
    }

    private static func addAhyBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAhyBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhyBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.aniseHyssopBloom(index: i)
            b.position = SCNVector3(p.x + 0.6 + Float(i % 4) * 0.12, 0.26, p.z + -0.35 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAhyStems(on root: SCNNode) {
        if root.childNode(withName: "htAhyStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhyStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.aniseHyssopStem(index: i)
            st.position = SCNVector3(p.x + 0.6 + Float(i % 4) * 0.12, 0.13, p.z + -0.35 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAhyLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAhyLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhyLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.aniseHyssopLeaf(index: i)
            l.position = SCNVector3(p.x + 0.55 + Float(i) * 0.12, 0.29, p.z + -0.4)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAhyBees(on root: SCNNode) {
        if root.childNode(withName: "htAhyBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhyBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.aniseHyssopBee(index: i)
            b.position = SCNVector3(p.x + 0.7 + Float(i) * 0.12, 0.36, p.z + -0.25)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAhyDew(on root: SCNNode) {
        if root.childNode(withName: "htAhyDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhyDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.aniseHyssopDew(index: i)
            d.position = SCNVector3(p.x + 0.65 + Float(i) * 0.08, 0.14, p.z + -0.3)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAhyGrass(on root: SCNNode) {
        if root.childNode(withName: "htAhyGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhyGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.aniseHyssopGrass(index: i)
            g.position = SCNVector3(p.x + 0.5 + Float(i) * 0.1, 0.28, p.z + -0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAhyButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAhyButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhyButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.aniseHyssopButterfly(index: i)
            b.position = SCNVector3(p.x + 0.75 + Float(i) * 0.2, 0.42, p.z + -0.2)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAhyStone(on root: SCNNode) {
        if root.childNode(withName: "htAhyStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhyStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.aniseHyssopStone(index: i)
            st.position = SCNVector3(p.x + 0.45 + Float(i) * 0.18, 0.05, p.z + -0.2)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAhySoil(on root: SCNNode) {
        if root.childNode(withName: "htAhySoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhySoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let so = GeometryKit3D.aniseHyssopSoil()
        so.position = SCNVector3(p.x + 0.75, 0.03, p.z + -0.3)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addAhyCloth(on root: SCNNode) {
        if root.childNode(withName: "htAhyCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhyCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let c = GeometryKit3D.aniseHyssopCloth()
        c.position = SCNVector3(p.x + 0.75, 0.04, p.z + -0.3)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addAhyBase(on root: SCNNode) {
        if root.childNode(withName: "htAhyBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhyBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let b = GeometryKit3D.aniseHyssopBase()
        b.position = SCNVector3(p.x + 0.75, 0.01, p.z + -0.3)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addAhyShadow(on root: SCNNode) {
        if root.childNode(withName: "htAhyShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhyShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let sh = GeometryKit3D.aniseHyssopShadow()
        sh.position = SCNVector3(p.x + 0.75, 0.005, p.z + -0.3)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishAniseHyssopMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
