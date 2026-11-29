import SceneKit
import UIKit

/// Soft HT SoftCuttingTorchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCuttingTorchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEWUBlooms(on: root)
        addEWUStems(on: root)
        addEWULeaves(on: root)
        addEWUBees(on: root)
        addEWUDew(on: root)
        addEWUGrass(on: root)
        addEWUButterfly(on: root)
        addEWUStone(on: root)
        addEWUSoil(on: root)
        addEWUCloth(on: root)
        addEWUBase(on: root)
        addEWUShadow(on: root)
        polishSoftCuttingTorchMossCrestMaterials(on: root)
    }

    private static func addEWUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEWUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWUBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCuttingTorchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEWUStems(on root: SCNNode) {
        if root.childNode(withName: "htEWUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWUStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCuttingTorchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEWULeaves(on root: SCNNode) {
        if root.childNode(withName: "htEWULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWULeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCuttingTorchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEWUBees(on root: SCNNode) {
        if root.childNode(withName: "htEWUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWUBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCuttingTorchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEWUDew(on root: SCNNode) {
        if root.childNode(withName: "htEWUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWUDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCuttingTorchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEWUGrass(on root: SCNNode) {
        if root.childNode(withName: "htEWUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWUGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCuttingTorchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEWUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEWUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWUButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCuttingTorchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEWUStone(on root: SCNNode) {
        if root.childNode(withName: "htEWUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWUStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCuttingTorchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEWUSoil(on root: SCNNode) {
        if root.childNode(withName: "htEWUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWUSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCuttingTorchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEWUCloth(on root: SCNNode) {
        if root.childNode(withName: "htEWUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWUCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCuttingTorchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEWUBase(on root: SCNNode) {
        if root.childNode(withName: "htEWUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWUBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCuttingTorchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEWUShadow(on root: SCNNode) {
        if root.childNode(withName: "htEWUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWUShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCuttingTorchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCuttingTorchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
