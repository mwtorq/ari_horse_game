import SceneKit
import UIKit

/// Soft HT SoftCupPlant accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCupPlantLook3D {

    static func applyAll(on root: SCNNode) {
        addCpnBlooms(on: root)
        addCpnStems(on: root)
        addCpnLeaves(on: root)
        addCpnBees(on: root)
        addCpnDew(on: root)
        addCpnGrass(on: root)
        addCpnButterfly(on: root)
        addCpnStone(on: root)
        addCpnSoil(on: root)
        addCpnCloth(on: root)
        addCpnBase(on: root)
        addCpnShadow(on: root)
        polishSoftCupPlantMaterials(on: root)
    }

    private static func addCpnBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCpnBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpnBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCupPlantBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCpnStems(on root: SCNNode) {
        if root.childNode(withName: "htCpnStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpnStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCupPlantStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCpnLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCpnLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpnLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCupPlantLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCpnBees(on root: SCNNode) {
        if root.childNode(withName: "htCpnBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpnBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCupPlantBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCpnDew(on root: SCNNode) {
        if root.childNode(withName: "htCpnDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpnDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCupPlantDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCpnGrass(on root: SCNNode) {
        if root.childNode(withName: "htCpnGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpnGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCupPlantGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCpnButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCpnButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpnButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCupPlantButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCpnStone(on root: SCNNode) {
        if root.childNode(withName: "htCpnStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpnStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCupPlantStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCpnSoil(on root: SCNNode) {
        if root.childNode(withName: "htCpnSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpnSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCupPlantSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCpnCloth(on root: SCNNode) {
        if root.childNode(withName: "htCpnCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpnCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCupPlantCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCpnBase(on root: SCNNode) {
        if root.childNode(withName: "htCpnBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpnBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCupPlantBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCpnShadow(on root: SCNNode) {
        if root.childNode(withName: "htCpnShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpnShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCupPlantShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCupPlantMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
