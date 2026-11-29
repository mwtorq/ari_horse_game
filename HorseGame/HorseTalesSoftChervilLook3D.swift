import SceneKit
import UIKit

/// Soft HT SoftChervil accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChervilLook3D {

    static func applyAll(on root: SCNNode) {
        addScvBlooms(on: root)
        addScvStems(on: root)
        addScvLeaves(on: root)
        addScvBees(on: root)
        addScvDew(on: root)
        addScvGrass(on: root)
        addScvButterfly(on: root)
        addScvStone(on: root)
        addScvSoil(on: root)
        addScvCloth(on: root)
        addScvBase(on: root)
        addScvShadow(on: root)
        polishSoftChervilMaterials(on: root)
    }

    private static func addScvBlooms(on root: SCNNode) {
        if root.childNode(withName: "htScvBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScvBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softChervilBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addScvStems(on root: SCNNode) {
        if root.childNode(withName: "htScvStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScvStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softChervilStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addScvLeaves(on root: SCNNode) {
        if root.childNode(withName: "htScvLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScvLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softChervilLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addScvBees(on root: SCNNode) {
        if root.childNode(withName: "htScvBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScvBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softChervilBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addScvDew(on root: SCNNode) {
        if root.childNode(withName: "htScvDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScvDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softChervilDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addScvGrass(on root: SCNNode) {
        if root.childNode(withName: "htScvGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScvGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softChervilGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addScvButterfly(on root: SCNNode) {
        if root.childNode(withName: "htScvButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScvButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softChervilButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addScvStone(on root: SCNNode) {
        if root.childNode(withName: "htScvStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScvStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softChervilStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addScvSoil(on root: SCNNode) {
        if root.childNode(withName: "htScvSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScvSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChervilSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addScvCloth(on root: SCNNode) {
        if root.childNode(withName: "htScvCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScvCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChervilCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addScvBase(on root: SCNNode) {
        if root.childNode(withName: "htScvBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScvBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChervilBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addScvShadow(on root: SCNNode) {
        if root.childNode(withName: "htScvShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScvShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChervilShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChervilMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
