import SceneKit
import UIKit

/// Soft HT SoftElectrolyteMixMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftElectrolyteMixMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBSXBlooms(on: root)
        addBSXStems(on: root)
        addBSXLeaves(on: root)
        addBSXBees(on: root)
        addBSXDew(on: root)
        addBSXGrass(on: root)
        addBSXButterfly(on: root)
        addBSXStone(on: root)
        addBSXSoil(on: root)
        addBSXCloth(on: root)
        addBSXBase(on: root)
        addBSXShadow(on: root)
        polishSoftElectrolyteMixMossCrestMaterials(on: root)
    }

    private static func addBSXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBSXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSXBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softElectrolyteMixMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBSXStems(on root: SCNNode) {
        if root.childNode(withName: "htBSXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSXStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softElectrolyteMixMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBSXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBSXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSXLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softElectrolyteMixMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBSXBees(on root: SCNNode) {
        if root.childNode(withName: "htBSXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSXBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softElectrolyteMixMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBSXDew(on root: SCNNode) {
        if root.childNode(withName: "htBSXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSXDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softElectrolyteMixMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBSXGrass(on root: SCNNode) {
        if root.childNode(withName: "htBSXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSXGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softElectrolyteMixMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBSXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBSXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSXButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softElectrolyteMixMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBSXStone(on root: SCNNode) {
        if root.childNode(withName: "htBSXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSXStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softElectrolyteMixMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBSXSoil(on root: SCNNode) {
        if root.childNode(withName: "htBSXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSXSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softElectrolyteMixMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBSXCloth(on root: SCNNode) {
        if root.childNode(withName: "htBSXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSXCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softElectrolyteMixMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBSXBase(on root: SCNNode) {
        if root.childNode(withName: "htBSXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSXBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softElectrolyteMixMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBSXShadow(on root: SCNNode) {
        if root.childNode(withName: "htBSXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSXShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softElectrolyteMixMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftElectrolyteMixMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
