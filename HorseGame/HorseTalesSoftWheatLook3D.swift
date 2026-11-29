import SceneKit
import UIKit

/// Soft HT SoftWheat accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWheatLook3D {

    static func applyAll(on root: SCNNode) {
        addSwhBlooms(on: root)
        addSwhStems(on: root)
        addSwhLeaves(on: root)
        addSwhBees(on: root)
        addSwhDew(on: root)
        addSwhGrass(on: root)
        addSwhButterfly(on: root)
        addSwhStone(on: root)
        addSwhSoil(on: root)
        addSwhCloth(on: root)
        addSwhBase(on: root)
        addSwhShadow(on: root)
        polishSoftWheatMaterials(on: root)
    }

    private static func addSwhBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSwhBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwhBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softWheatBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSwhStems(on root: SCNNode) {
        if root.childNode(withName: "htSwhStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwhStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softWheatStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSwhLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSwhLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwhLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softWheatLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSwhBees(on root: SCNNode) {
        if root.childNode(withName: "htSwhBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwhBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softWheatBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSwhDew(on root: SCNNode) {
        if root.childNode(withName: "htSwhDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwhDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softWheatDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSwhGrass(on root: SCNNode) {
        if root.childNode(withName: "htSwhGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwhGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softWheatGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSwhButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSwhButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwhButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softWheatButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSwhStone(on root: SCNNode) {
        if root.childNode(withName: "htSwhStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwhStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softWheatStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSwhSoil(on root: SCNNode) {
        if root.childNode(withName: "htSwhSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwhSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWheatSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSwhCloth(on root: SCNNode) {
        if root.childNode(withName: "htSwhCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwhCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWheatCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSwhBase(on root: SCNNode) {
        if root.childNode(withName: "htSwhBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwhBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWheatBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSwhShadow(on root: SCNNode) {
        if root.childNode(withName: "htSwhShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSwhShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWheatShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWheatMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
