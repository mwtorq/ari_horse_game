import SceneKit
import UIKit

/// Soft HT SoftVesperSparrowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftVesperSparrowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBHUBlooms(on: root)
        addBHUStems(on: root)
        addBHULeaves(on: root)
        addBHUBees(on: root)
        addBHUDew(on: root)
        addBHUGrass(on: root)
        addBHUButterfly(on: root)
        addBHUStone(on: root)
        addBHUSoil(on: root)
        addBHUCloth(on: root)
        addBHUBase(on: root)
        addBHUShadow(on: root)
        polishSoftVesperSparrowMossCrestMaterials(on: root)
    }

    private static func addBHUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBHUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHUBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softVesperSparrowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBHUStems(on root: SCNNode) {
        if root.childNode(withName: "htBHUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHUStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softVesperSparrowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBHULeaves(on root: SCNNode) {
        if root.childNode(withName: "htBHULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHULeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softVesperSparrowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBHUBees(on root: SCNNode) {
        if root.childNode(withName: "htBHUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHUBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softVesperSparrowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBHUDew(on root: SCNNode) {
        if root.childNode(withName: "htBHUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHUDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softVesperSparrowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBHUGrass(on root: SCNNode) {
        if root.childNode(withName: "htBHUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHUGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softVesperSparrowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBHUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBHUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHUButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softVesperSparrowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBHUStone(on root: SCNNode) {
        if root.childNode(withName: "htBHUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHUStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softVesperSparrowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBHUSoil(on root: SCNNode) {
        if root.childNode(withName: "htBHUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHUSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softVesperSparrowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBHUCloth(on root: SCNNode) {
        if root.childNode(withName: "htBHUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHUCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softVesperSparrowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBHUBase(on root: SCNNode) {
        if root.childNode(withName: "htBHUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHUBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softVesperSparrowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBHUShadow(on root: SCNNode) {
        if root.childNode(withName: "htBHUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHUShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softVesperSparrowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftVesperSparrowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
