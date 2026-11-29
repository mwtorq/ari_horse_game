import SceneKit
import UIKit

/// Soft HT SoftHotTubHoofMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHotTubHoofMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEZUBlooms(on: root)
        addEZUStems(on: root)
        addEZULeaves(on: root)
        addEZUBees(on: root)
        addEZUDew(on: root)
        addEZUGrass(on: root)
        addEZUButterfly(on: root)
        addEZUStone(on: root)
        addEZUSoil(on: root)
        addEZUCloth(on: root)
        addEZUBase(on: root)
        addEZUShadow(on: root)
        polishSoftHotTubHoofMossCrestMaterials(on: root)
    }

    private static func addEZUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEZUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZUBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softHotTubHoofMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEZUStems(on root: SCNNode) {
        if root.childNode(withName: "htEZUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZUStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softHotTubHoofMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEZULeaves(on root: SCNNode) {
        if root.childNode(withName: "htEZULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZULeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softHotTubHoofMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEZUBees(on root: SCNNode) {
        if root.childNode(withName: "htEZUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZUBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softHotTubHoofMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEZUDew(on root: SCNNode) {
        if root.childNode(withName: "htEZUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZUDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softHotTubHoofMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEZUGrass(on root: SCNNode) {
        if root.childNode(withName: "htEZUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZUGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softHotTubHoofMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEZUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEZUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZUButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softHotTubHoofMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEZUStone(on root: SCNNode) {
        if root.childNode(withName: "htEZUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZUStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softHotTubHoofMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEZUSoil(on root: SCNNode) {
        if root.childNode(withName: "htEZUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZUSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHotTubHoofMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEZUCloth(on root: SCNNode) {
        if root.childNode(withName: "htEZUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZUCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHotTubHoofMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEZUBase(on root: SCNNode) {
        if root.childNode(withName: "htEZUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZUBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHotTubHoofMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEZUShadow(on root: SCNNode) {
        if root.childNode(withName: "htEZUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZUShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHotTubHoofMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHotTubHoofMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
