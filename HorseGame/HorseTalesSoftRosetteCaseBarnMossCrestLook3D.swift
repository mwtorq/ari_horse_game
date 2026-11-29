import SceneKit
import UIKit

/// Soft HT SoftRosetteCaseBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRosetteCaseBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addISEBlooms(on: root)
        addISEStems(on: root)
        addISELeaves(on: root)
        addISEBees(on: root)
        addISEDew(on: root)
        addISEGrass(on: root)
        addISEButterfly(on: root)
        addISEStone(on: root)
        addISESoil(on: root)
        addISECloth(on: root)
        addISEBase(on: root)
        addISEShadow(on: root)
        polishSoftRosetteCaseBarnMossCrestMaterials(on: root)
    }

    private static func addISEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htISEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISEBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softRosetteCaseBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addISEStems(on root: SCNNode) {
        if root.childNode(withName: "htISEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISEStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softRosetteCaseBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addISELeaves(on root: SCNNode) {
        if root.childNode(withName: "htISELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISELeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softRosetteCaseBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addISEBees(on root: SCNNode) {
        if root.childNode(withName: "htISEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISEBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softRosetteCaseBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addISEDew(on root: SCNNode) {
        if root.childNode(withName: "htISEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISEDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softRosetteCaseBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addISEGrass(on root: SCNNode) {
        if root.childNode(withName: "htISEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISEGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softRosetteCaseBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addISEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htISEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISEButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softRosetteCaseBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addISEStone(on root: SCNNode) {
        if root.childNode(withName: "htISEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISEStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softRosetteCaseBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addISESoil(on root: SCNNode) {
        if root.childNode(withName: "htISESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISESoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRosetteCaseBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addISECloth(on root: SCNNode) {
        if root.childNode(withName: "htISECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISECloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRosetteCaseBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addISEBase(on root: SCNNode) {
        if root.childNode(withName: "htISEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISEBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRosetteCaseBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addISEShadow(on root: SCNNode) {
        if root.childNode(withName: "htISEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISEShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRosetteCaseBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRosetteCaseBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
