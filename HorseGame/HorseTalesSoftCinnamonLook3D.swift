import SceneKit
import UIKit

/// Soft HT SoftCinnamon accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCinnamonLook3D {

    static func applyAll(on root: SCNNode) {
        addCinBlooms(on: root)
        addCinStems(on: root)
        addCinLeaves(on: root)
        addCinBees(on: root)
        addCinDew(on: root)
        addCinGrass(on: root)
        addCinButterfly(on: root)
        addCinStone(on: root)
        addCinSoil(on: root)
        addCinCloth(on: root)
        addCinBase(on: root)
        addCinShadow(on: root)
        polishSoftCinnamonMaterials(on: root)
    }

    private static func addCinBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCinBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCinBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCinnamonBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCinStems(on root: SCNNode) {
        if root.childNode(withName: "htCinStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCinStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCinnamonStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCinLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCinLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCinLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCinnamonLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCinBees(on root: SCNNode) {
        if root.childNode(withName: "htCinBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCinBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCinnamonBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCinDew(on root: SCNNode) {
        if root.childNode(withName: "htCinDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCinDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCinnamonDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCinGrass(on root: SCNNode) {
        if root.childNode(withName: "htCinGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCinGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCinnamonGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCinButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCinButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCinButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCinnamonButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCinStone(on root: SCNNode) {
        if root.childNode(withName: "htCinStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCinStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCinnamonStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCinSoil(on root: SCNNode) {
        if root.childNode(withName: "htCinSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCinSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCinnamonSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCinCloth(on root: SCNNode) {
        if root.childNode(withName: "htCinCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCinCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCinnamonCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCinBase(on root: SCNNode) {
        if root.childNode(withName: "htCinBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCinBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCinnamonBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCinShadow(on root: SCNNode) {
        if root.childNode(withName: "htCinShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCinShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCinnamonShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCinnamonMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
