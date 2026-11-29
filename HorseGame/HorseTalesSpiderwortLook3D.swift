import SceneKit
import UIKit

/// Soft HT Spiderwort accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSpiderwortLook3D {

    static func applyAll(on root: SCNNode) {
        addSpdBlooms(on: root)
        addSpdStems(on: root)
        addSpdLeaves(on: root)
        addSpdBees(on: root)
        addSpdDew(on: root)
        addSpdGrass(on: root)
        addSpdButterfly(on: root)
        addSpdStone(on: root)
        addSpdSoil(on: root)
        addSpdCloth(on: root)
        addSpdBase(on: root)
        addSpdShadow(on: root)
        polishSpiderwortMaterials(on: root)
    }

    private static func addSpdBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSpdBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpdBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.spiderwortBloom(index: i)
            b.position = SCNVector3(p.x + -0.45 + Float(i % 4) * 0.12, 0.14, p.z + -0.4 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSpdStems(on root: SCNNode) {
        if root.childNode(withName: "htSpdStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpdStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.spiderwortStem(index: i)
            st.position = SCNVector3(p.x + -0.45 + Float(i % 4) * 0.12, 0.07, p.z + -0.4 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSpdLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSpdLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpdLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.spiderwortLeaf(index: i)
            l.position = SCNVector3(p.x + -0.5 + Float(i) * 0.12, 0.17, p.z + -0.45)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSpdBees(on root: SCNNode) {
        if root.childNode(withName: "htSpdBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpdBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.spiderwortBee(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i) * 0.12, 0.24, p.z + -0.3)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSpdDew(on root: SCNNode) {
        if root.childNode(withName: "htSpdDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpdDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.spiderwortDew(index: i)
            d.position = SCNVector3(p.x + -0.4 + Float(i) * 0.08, 0.08, p.z + -0.35)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSpdGrass(on root: SCNNode) {
        if root.childNode(withName: "htSpdGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpdGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.spiderwortGrass(index: i)
            g.position = SCNVector3(p.x + -0.55 + Float(i) * 0.1, 0.16, p.z + -0.5)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSpdButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSpdButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpdButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.spiderwortButterfly(index: i)
            b.position = SCNVector3(p.x + -0.3 + Float(i) * 0.2, 0.3, p.z + -0.25)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSpdStone(on root: SCNNode) {
        if root.childNode(withName: "htSpdStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpdStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.spiderwortStone(index: i)
            st.position = SCNVector3(p.x + -0.6 + Float(i) * 0.18, 0.05, p.z + -0.25)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSpdSoil(on root: SCNNode) {
        if root.childNode(withName: "htSpdSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpdSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let so = GeometryKit3D.spiderwortSoil()
        so.position = SCNVector3(p.x + -0.3, 0.03, p.z + -0.35)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addSpdCloth(on root: SCNNode) {
        if root.childNode(withName: "htSpdCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpdCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let c = GeometryKit3D.spiderwortCloth()
        c.position = SCNVector3(p.x + -0.3, 0.04, p.z + -0.35)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addSpdBase(on root: SCNNode) {
        if root.childNode(withName: "htSpdBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpdBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let b = GeometryKit3D.spiderwortBase()
        b.position = SCNVector3(p.x + -0.3, 0.01, p.z + -0.35)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addSpdShadow(on root: SCNNode) {
        if root.childNode(withName: "htSpdShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpdShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let sh = GeometryKit3D.spiderwortShadow()
        sh.position = SCNVector3(p.x + -0.3, 0.005, p.z + -0.35)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishSpiderwortMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
