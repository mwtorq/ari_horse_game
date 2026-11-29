import SceneKit
import UIKit

/// Soft HT SoftCO2BottleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCO2BottleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEIEBlooms(on: root)
        addEIEStems(on: root)
        addEIELeaves(on: root)
        addEIEBees(on: root)
        addEIEDew(on: root)
        addEIEGrass(on: root)
        addEIEButterfly(on: root)
        addEIEStone(on: root)
        addEIESoil(on: root)
        addEIECloth(on: root)
        addEIEBase(on: root)
        addEIEShadow(on: root)
        polishSoftCO2BottleMossCrestMaterials(on: root)
    }

    private static func addEIEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEIEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIEBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCO2BottleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEIEStems(on root: SCNNode) {
        if root.childNode(withName: "htEIEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIEStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCO2BottleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEIELeaves(on root: SCNNode) {
        if root.childNode(withName: "htEIELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIELeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCO2BottleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEIEBees(on root: SCNNode) {
        if root.childNode(withName: "htEIEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIEBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCO2BottleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEIEDew(on root: SCNNode) {
        if root.childNode(withName: "htEIEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIEDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCO2BottleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEIEGrass(on root: SCNNode) {
        if root.childNode(withName: "htEIEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIEGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCO2BottleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEIEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEIEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIEButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCO2BottleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEIEStone(on root: SCNNode) {
        if root.childNode(withName: "htEIEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIEStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCO2BottleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEIESoil(on root: SCNNode) {
        if root.childNode(withName: "htEIESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIESoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCO2BottleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEIECloth(on root: SCNNode) {
        if root.childNode(withName: "htEIECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIECloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCO2BottleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEIEBase(on root: SCNNode) {
        if root.childNode(withName: "htEIEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIEBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCO2BottleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEIEShadow(on root: SCNNode) {
        if root.childNode(withName: "htEIEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIEShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCO2BottleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCO2BottleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
