import SceneKit
import UIKit

/// Soft HT SoftValerian accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftValerianLook3D {

    static func applyAll(on root: SCNNode) {
        addVlnBlooms(on: root)
        addVlnStems(on: root)
        addVlnLeaves(on: root)
        addVlnBees(on: root)
        addVlnDew(on: root)
        addVlnGrass(on: root)
        addVlnButterfly(on: root)
        addVlnStone(on: root)
        addVlnSoil(on: root)
        addVlnCloth(on: root)
        addVlnBase(on: root)
        addVlnShadow(on: root)
        polishSoftValerianMaterials(on: root)
    }

    private static func addVlnBlooms(on root: SCNNode) {
        if root.childNode(withName: "htVlnBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVlnBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softValerianBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVlnStems(on root: SCNNode) {
        if root.childNode(withName: "htVlnStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVlnStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softValerianStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVlnLeaves(on root: SCNNode) {
        if root.childNode(withName: "htVlnLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVlnLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softValerianLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addVlnBees(on root: SCNNode) {
        if root.childNode(withName: "htVlnBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVlnBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softValerianBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVlnDew(on root: SCNNode) {
        if root.childNode(withName: "htVlnDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVlnDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softValerianDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addVlnGrass(on root: SCNNode) {
        if root.childNode(withName: "htVlnGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVlnGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softValerianGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addVlnButterfly(on root: SCNNode) {
        if root.childNode(withName: "htVlnButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVlnButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softValerianButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVlnStone(on root: SCNNode) {
        if root.childNode(withName: "htVlnStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVlnStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softValerianStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVlnSoil(on root: SCNNode) {
        if root.childNode(withName: "htVlnSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVlnSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softValerianSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVlnCloth(on root: SCNNode) {
        if root.childNode(withName: "htVlnCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVlnCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softValerianCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVlnBase(on root: SCNNode) {
        if root.childNode(withName: "htVlnBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVlnBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softValerianBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVlnShadow(on root: SCNNode) {
        if root.childNode(withName: "htVlnShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVlnShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softValerianShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftValerianMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
