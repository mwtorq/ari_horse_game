import SceneKit
import UIKit

/// Soft HT SoftCocklebur accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCockleburLook3D {

    static func applyAll(on root: SCNNode) {
        addCkbBlooms(on: root)
        addCkbStems(on: root)
        addCkbLeaves(on: root)
        addCkbBees(on: root)
        addCkbDew(on: root)
        addCkbGrass(on: root)
        addCkbButterfly(on: root)
        addCkbStone(on: root)
        addCkbSoil(on: root)
        addCkbCloth(on: root)
        addCkbBase(on: root)
        addCkbShadow(on: root)
        polishSoftCockleburMaterials(on: root)
    }

    private static func addCkbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCkbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCkbBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCockleburBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCkbStems(on root: SCNNode) {
        if root.childNode(withName: "htCkbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCkbStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCockleburStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCkbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCkbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCkbLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCockleburLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCkbBees(on root: SCNNode) {
        if root.childNode(withName: "htCkbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCkbBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCockleburBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCkbDew(on root: SCNNode) {
        if root.childNode(withName: "htCkbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCkbDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCockleburDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCkbGrass(on root: SCNNode) {
        if root.childNode(withName: "htCkbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCkbGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCockleburGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCkbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCkbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCkbButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCockleburButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCkbStone(on root: SCNNode) {
        if root.childNode(withName: "htCkbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCkbStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCockleburStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCkbSoil(on root: SCNNode) {
        if root.childNode(withName: "htCkbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCkbSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCockleburSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCkbCloth(on root: SCNNode) {
        if root.childNode(withName: "htCkbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCkbCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCockleburCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCkbBase(on root: SCNNode) {
        if root.childNode(withName: "htCkbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCkbBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCockleburBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCkbShadow(on root: SCNNode) {
        if root.childNode(withName: "htCkbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCkbShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCockleburShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCockleburMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
