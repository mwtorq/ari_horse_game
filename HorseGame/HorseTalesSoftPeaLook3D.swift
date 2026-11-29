import SceneKit
import UIKit

/// Soft HT SoftPea accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPeaLook3D {

    static func applyAll(on root: SCNNode) {
        addPaeBlooms(on: root)
        addPaeStems(on: root)
        addPaeLeaves(on: root)
        addPaeBees(on: root)
        addPaeDew(on: root)
        addPaeGrass(on: root)
        addPaeButterfly(on: root)
        addPaeStone(on: root)
        addPaeSoil(on: root)
        addPaeCloth(on: root)
        addPaeBase(on: root)
        addPaeShadow(on: root)
        polishSoftPeaMaterials(on: root)
    }

    private static func addPaeBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPaeBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPaeBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPeaBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPaeStems(on root: SCNNode) {
        if root.childNode(withName: "htPaeStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPaeStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPeaStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPaeLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPaeLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPaeLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPeaLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPaeBees(on root: SCNNode) {
        if root.childNode(withName: "htPaeBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPaeBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPeaBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPaeDew(on root: SCNNode) {
        if root.childNode(withName: "htPaeDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPaeDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPeaDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPaeGrass(on root: SCNNode) {
        if root.childNode(withName: "htPaeGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPaeGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPeaGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPaeButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPaeButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPaeButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPeaButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPaeStone(on root: SCNNode) {
        if root.childNode(withName: "htPaeStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPaeStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPeaStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPaeSoil(on root: SCNNode) {
        if root.childNode(withName: "htPaeSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPaeSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPeaSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPaeCloth(on root: SCNNode) {
        if root.childNode(withName: "htPaeCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPaeCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPeaCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPaeBase(on root: SCNNode) {
        if root.childNode(withName: "htPaeBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPaeBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPeaBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPaeShadow(on root: SCNNode) {
        if root.childNode(withName: "htPaeShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPaeShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPeaShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPeaMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
