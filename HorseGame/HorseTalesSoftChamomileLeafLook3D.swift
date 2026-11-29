import SceneKit
import UIKit

/// Soft HT SoftChamomileLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChamomileLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addChlBlooms(on: root)
        addChlStems(on: root)
        addChlLeaves(on: root)
        addChlBees(on: root)
        addChlDew(on: root)
        addChlGrass(on: root)
        addChlButterfly(on: root)
        addChlStone(on: root)
        addChlSoil(on: root)
        addChlCloth(on: root)
        addChlBase(on: root)
        addChlShadow(on: root)
        polishSoftChamomileLeafMaterials(on: root)
    }

    private static func addChlBlooms(on root: SCNNode) {
        if root.childNode(withName: "htChlBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChlBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softChamomileLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.57 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addChlStems(on root: SCNNode) {
        if root.childNode(withName: "htChlStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChlStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softChamomileLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.57 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addChlLeaves(on root: SCNNode) {
        if root.childNode(withName: "htChlLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChlLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softChamomileLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.52)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addChlBees(on root: SCNNode) {
        if root.childNode(withName: "htChlBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChlBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softChamomileLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.67)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addChlDew(on root: SCNNode) {
        if root.childNode(withName: "htChlDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChlDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softChamomileLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.62)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addChlGrass(on root: SCNNode) {
        if root.childNode(withName: "htChlGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChlGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softChamomileLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.47)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addChlButterfly(on root: SCNNode) {
        if root.childNode(withName: "htChlButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChlButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softChamomileLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addChlStone(on root: SCNNode) {
        if root.childNode(withName: "htChlStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChlStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softChamomileLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.72)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addChlSoil(on root: SCNNode) {
        if root.childNode(withName: "htChlSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChlSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChamomileLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.62)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addChlCloth(on root: SCNNode) {
        if root.childNode(withName: "htChlCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChlCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChamomileLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.62)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addChlBase(on root: SCNNode) {
        if root.childNode(withName: "htChlBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChlBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChamomileLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.62)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addChlShadow(on root: SCNNode) {
        if root.childNode(withName: "htChlShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChlShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChamomileLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.62)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChamomileLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
