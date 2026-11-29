import SceneKit
import UIKit

/// Soft HT SoftTSlotNutMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTSlotNutMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEGUBlooms(on: root)
        addEGUStems(on: root)
        addEGULeaves(on: root)
        addEGUBees(on: root)
        addEGUDew(on: root)
        addEGUGrass(on: root)
        addEGUButterfly(on: root)
        addEGUStone(on: root)
        addEGUSoil(on: root)
        addEGUCloth(on: root)
        addEGUBase(on: root)
        addEGUShadow(on: root)
        polishSoftTSlotNutMossCrestMaterials(on: root)
    }

    private static func addEGUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEGUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGUBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softTSlotNutMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEGUStems(on root: SCNNode) {
        if root.childNode(withName: "htEGUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGUStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softTSlotNutMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEGULeaves(on root: SCNNode) {
        if root.childNode(withName: "htEGULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGULeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softTSlotNutMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEGUBees(on root: SCNNode) {
        if root.childNode(withName: "htEGUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGUBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softTSlotNutMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEGUDew(on root: SCNNode) {
        if root.childNode(withName: "htEGUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGUDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softTSlotNutMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEGUGrass(on root: SCNNode) {
        if root.childNode(withName: "htEGUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGUGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softTSlotNutMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEGUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEGUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGUButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softTSlotNutMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEGUStone(on root: SCNNode) {
        if root.childNode(withName: "htEGUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGUStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softTSlotNutMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEGUSoil(on root: SCNNode) {
        if root.childNode(withName: "htEGUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGUSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTSlotNutMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEGUCloth(on root: SCNNode) {
        if root.childNode(withName: "htEGUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGUCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTSlotNutMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEGUBase(on root: SCNNode) {
        if root.childNode(withName: "htEGUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGUBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTSlotNutMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEGUShadow(on root: SCNNode) {
        if root.childNode(withName: "htEGUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGUShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTSlotNutMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTSlotNutMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
