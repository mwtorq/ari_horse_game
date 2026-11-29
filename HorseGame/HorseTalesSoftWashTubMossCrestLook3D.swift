import SceneKit
import UIKit

/// Soft HT SoftWashTubMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWashTubMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDTUBlooms(on: root)
        addDTUStems(on: root)
        addDTULeaves(on: root)
        addDTUBees(on: root)
        addDTUDew(on: root)
        addDTUGrass(on: root)
        addDTUButterfly(on: root)
        addDTUStone(on: root)
        addDTUSoil(on: root)
        addDTUCloth(on: root)
        addDTUBase(on: root)
        addDTUShadow(on: root)
        polishSoftWashTubMossCrestMaterials(on: root)
    }

    private static func addDTUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDTUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTUBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softWashTubMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDTUStems(on root: SCNNode) {
        if root.childNode(withName: "htDTUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTUStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softWashTubMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDTULeaves(on root: SCNNode) {
        if root.childNode(withName: "htDTULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTULeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softWashTubMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDTUBees(on root: SCNNode) {
        if root.childNode(withName: "htDTUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTUBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softWashTubMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDTUDew(on root: SCNNode) {
        if root.childNode(withName: "htDTUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTUDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softWashTubMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDTUGrass(on root: SCNNode) {
        if root.childNode(withName: "htDTUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTUGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softWashTubMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDTUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDTUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTUButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softWashTubMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDTUStone(on root: SCNNode) {
        if root.childNode(withName: "htDTUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTUStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softWashTubMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDTUSoil(on root: SCNNode) {
        if root.childNode(withName: "htDTUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTUSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWashTubMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDTUCloth(on root: SCNNode) {
        if root.childNode(withName: "htDTUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTUCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWashTubMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDTUBase(on root: SCNNode) {
        if root.childNode(withName: "htDTUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTUBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWashTubMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDTUShadow(on root: SCNNode) {
        if root.childNode(withName: "htDTUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTUShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWashTubMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWashTubMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
