import SceneKit
import UIKit

/// Soft HT SoftOnion accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOnionLook3D {

    static func applyAll(on root: SCNNode) {
        addSonBlooms(on: root)
        addSonStems(on: root)
        addSonLeaves(on: root)
        addSonBees(on: root)
        addSonDew(on: root)
        addSonGrass(on: root)
        addSonButterfly(on: root)
        addSonStone(on: root)
        addSonSoil(on: root)
        addSonCloth(on: root)
        addSonBase(on: root)
        addSonShadow(on: root)
        polishSoftOnionMaterials(on: root)
    }

    private static func addSonBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSonBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSonBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softOnionBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSonStems(on root: SCNNode) {
        if root.childNode(withName: "htSonStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSonStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softOnionStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSonLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSonLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSonLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softOnionLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSonBees(on root: SCNNode) {
        if root.childNode(withName: "htSonBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSonBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softOnionBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSonDew(on root: SCNNode) {
        if root.childNode(withName: "htSonDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSonDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softOnionDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSonGrass(on root: SCNNode) {
        if root.childNode(withName: "htSonGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSonGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softOnionGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSonButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSonButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSonButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softOnionButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSonStone(on root: SCNNode) {
        if root.childNode(withName: "htSonStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSonStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softOnionStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSonSoil(on root: SCNNode) {
        if root.childNode(withName: "htSonSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSonSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOnionSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSonCloth(on root: SCNNode) {
        if root.childNode(withName: "htSonCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSonCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOnionCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSonBase(on root: SCNNode) {
        if root.childNode(withName: "htSonBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSonBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOnionBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSonShadow(on root: SCNNode) {
        if root.childNode(withName: "htSonShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSonShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOnionShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOnionMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
