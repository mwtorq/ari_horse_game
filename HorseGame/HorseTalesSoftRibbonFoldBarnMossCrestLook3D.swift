import SceneKit
import UIKit

/// Soft HT SoftRibbonFoldBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRibbonFoldBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIOMBlooms(on: root)
        addIOMStems(on: root)
        addIOMLeaves(on: root)
        addIOMBees(on: root)
        addIOMDew(on: root)
        addIOMGrass(on: root)
        addIOMButterfly(on: root)
        addIOMStone(on: root)
        addIOMSoil(on: root)
        addIOMCloth(on: root)
        addIOMBase(on: root)
        addIOMShadow(on: root)
        polishSoftRibbonFoldBarnMossCrestMaterials(on: root)
    }

    private static func addIOMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIOMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOMBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softRibbonFoldBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIOMStems(on root: SCNNode) {
        if root.childNode(withName: "htIOMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOMStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softRibbonFoldBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIOMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIOMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOMLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softRibbonFoldBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIOMBees(on root: SCNNode) {
        if root.childNode(withName: "htIOMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOMBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softRibbonFoldBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIOMDew(on root: SCNNode) {
        if root.childNode(withName: "htIOMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOMDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softRibbonFoldBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIOMGrass(on root: SCNNode) {
        if root.childNode(withName: "htIOMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOMGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softRibbonFoldBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIOMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIOMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOMButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softRibbonFoldBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIOMStone(on root: SCNNode) {
        if root.childNode(withName: "htIOMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOMStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softRibbonFoldBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIOMSoil(on root: SCNNode) {
        if root.childNode(withName: "htIOMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOMSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRibbonFoldBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIOMCloth(on root: SCNNode) {
        if root.childNode(withName: "htIOMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOMCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRibbonFoldBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIOMBase(on root: SCNNode) {
        if root.childNode(withName: "htIOMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOMBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRibbonFoldBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIOMShadow(on root: SCNNode) {
        if root.childNode(withName: "htIOMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOMShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRibbonFoldBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRibbonFoldBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
