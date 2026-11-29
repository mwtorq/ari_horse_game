import SceneKit
import UIKit

/// Soft HT SoftCoolerSheetBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCoolerSheetBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFGUBlooms(on: root)
        addFGUStems(on: root)
        addFGULeaves(on: root)
        addFGUBees(on: root)
        addFGUDew(on: root)
        addFGUGrass(on: root)
        addFGUButterfly(on: root)
        addFGUStone(on: root)
        addFGUSoil(on: root)
        addFGUCloth(on: root)
        addFGUBase(on: root)
        addFGUShadow(on: root)
        polishSoftCoolerSheetBarnMossCrestMaterials(on: root)
    }

    private static func addFGUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFGUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGUBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCoolerSheetBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFGUStems(on root: SCNNode) {
        if root.childNode(withName: "htFGUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGUStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCoolerSheetBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFGULeaves(on root: SCNNode) {
        if root.childNode(withName: "htFGULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGULeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCoolerSheetBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFGUBees(on root: SCNNode) {
        if root.childNode(withName: "htFGUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGUBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCoolerSheetBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFGUDew(on root: SCNNode) {
        if root.childNode(withName: "htFGUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGUDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCoolerSheetBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFGUGrass(on root: SCNNode) {
        if root.childNode(withName: "htFGUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGUGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCoolerSheetBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFGUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFGUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGUButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCoolerSheetBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFGUStone(on root: SCNNode) {
        if root.childNode(withName: "htFGUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGUStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCoolerSheetBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFGUSoil(on root: SCNNode) {
        if root.childNode(withName: "htFGUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGUSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCoolerSheetBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFGUCloth(on root: SCNNode) {
        if root.childNode(withName: "htFGUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGUCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCoolerSheetBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFGUBase(on root: SCNNode) {
        if root.childNode(withName: "htFGUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGUBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCoolerSheetBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFGUShadow(on root: SCNNode) {
        if root.childNode(withName: "htFGUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGUShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCoolerSheetBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCoolerSheetBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
