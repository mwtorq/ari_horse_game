import SceneKit
import UIKit

/// Soft HT SoftRibbonRackBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRibbonRackBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGJCBlooms(on: root)
        addGJCStems(on: root)
        addGJCLeaves(on: root)
        addGJCBees(on: root)
        addGJCDew(on: root)
        addGJCGrass(on: root)
        addGJCButterfly(on: root)
        addGJCStone(on: root)
        addGJCSoil(on: root)
        addGJCCloth(on: root)
        addGJCBase(on: root)
        addGJCShadow(on: root)
        polishSoftRibbonRackBarnMossCrestMaterials(on: root)
    }

    private static func addGJCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGJCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJCBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softRibbonRackBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGJCStems(on root: SCNNode) {
        if root.childNode(withName: "htGJCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJCStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softRibbonRackBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGJCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGJCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJCLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softRibbonRackBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGJCBees(on root: SCNNode) {
        if root.childNode(withName: "htGJCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJCBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softRibbonRackBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGJCDew(on root: SCNNode) {
        if root.childNode(withName: "htGJCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJCDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softRibbonRackBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGJCGrass(on root: SCNNode) {
        if root.childNode(withName: "htGJCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJCGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softRibbonRackBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGJCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGJCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJCButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softRibbonRackBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGJCStone(on root: SCNNode) {
        if root.childNode(withName: "htGJCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJCStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softRibbonRackBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGJCSoil(on root: SCNNode) {
        if root.childNode(withName: "htGJCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJCSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRibbonRackBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGJCCloth(on root: SCNNode) {
        if root.childNode(withName: "htGJCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJCCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRibbonRackBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGJCBase(on root: SCNNode) {
        if root.childNode(withName: "htGJCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJCBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRibbonRackBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGJCShadow(on root: SCNNode) {
        if root.childNode(withName: "htGJCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJCShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRibbonRackBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRibbonRackBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
