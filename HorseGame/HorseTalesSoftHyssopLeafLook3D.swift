import SceneKit
import UIKit

/// Soft HT SoftHyssopLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHyssopLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addHylBlooms(on: root)
        addHylStems(on: root)
        addHylLeaves(on: root)
        addHylBees(on: root)
        addHylDew(on: root)
        addHylGrass(on: root)
        addHylButterfly(on: root)
        addHylStone(on: root)
        addHylSoil(on: root)
        addHylCloth(on: root)
        addHylBase(on: root)
        addHylShadow(on: root)
        polishSoftHyssopLeafMaterials(on: root)
    }

    private static func addHylBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHylBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHylBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softHyssopLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.47 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHylStems(on root: SCNNode) {
        if root.childNode(withName: "htHylStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHylStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softHyssopLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.47 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHylLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHylLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHylLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softHyssopLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.42)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHylBees(on root: SCNNode) {
        if root.childNode(withName: "htHylBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHylBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softHyssopLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.57)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHylDew(on root: SCNNode) {
        if root.childNode(withName: "htHylDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHylDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softHyssopLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.52)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHylGrass(on root: SCNNode) {
        if root.childNode(withName: "htHylGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHylGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softHyssopLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.37)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHylButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHylButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHylButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softHyssopLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.62)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHylStone(on root: SCNNode) {
        if root.childNode(withName: "htHylStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHylStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softHyssopLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.62)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHylSoil(on root: SCNNode) {
        if root.childNode(withName: "htHylSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHylSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHyssopLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.52)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHylCloth(on root: SCNNode) {
        if root.childNode(withName: "htHylCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHylCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHyssopLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.52)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHylBase(on root: SCNNode) {
        if root.childNode(withName: "htHylBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHylBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHyssopLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.52)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHylShadow(on root: SCNNode) {
        if root.childNode(withName: "htHylShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHylShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHyssopLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.52)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHyssopLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
