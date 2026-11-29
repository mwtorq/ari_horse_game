import SceneKit
import UIKit

/// Soft HT SoftCoolerSheetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCoolerSheetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAUCBlooms(on: root)
        addAUCStems(on: root)
        addAUCLeaves(on: root)
        addAUCBees(on: root)
        addAUCDew(on: root)
        addAUCGrass(on: root)
        addAUCButterfly(on: root)
        addAUCStone(on: root)
        addAUCSoil(on: root)
        addAUCCloth(on: root)
        addAUCBase(on: root)
        addAUCShadow(on: root)
        polishSoftCoolerSheetMossCrestMaterials(on: root)
    }

    private static func addAUCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAUCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUCBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCoolerSheetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAUCStems(on root: SCNNode) {
        if root.childNode(withName: "htAUCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUCStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCoolerSheetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAUCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAUCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUCLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCoolerSheetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAUCBees(on root: SCNNode) {
        if root.childNode(withName: "htAUCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUCBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCoolerSheetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAUCDew(on root: SCNNode) {
        if root.childNode(withName: "htAUCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUCDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCoolerSheetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAUCGrass(on root: SCNNode) {
        if root.childNode(withName: "htAUCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUCGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCoolerSheetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAUCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAUCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUCButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCoolerSheetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAUCStone(on root: SCNNode) {
        if root.childNode(withName: "htAUCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUCStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCoolerSheetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAUCSoil(on root: SCNNode) {
        if root.childNode(withName: "htAUCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUCSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCoolerSheetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAUCCloth(on root: SCNNode) {
        if root.childNode(withName: "htAUCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUCCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCoolerSheetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAUCBase(on root: SCNNode) {
        if root.childNode(withName: "htAUCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUCBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCoolerSheetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAUCShadow(on root: SCNNode) {
        if root.childNode(withName: "htAUCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUCShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCoolerSheetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCoolerSheetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
