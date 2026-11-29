import SceneKit
import UIKit

/// Soft HT SoftCrossTieBlockMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrossTieBlockMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHCUBlooms(on: root)
        addHCUStems(on: root)
        addHCULeaves(on: root)
        addHCUBees(on: root)
        addHCUDew(on: root)
        addHCUGrass(on: root)
        addHCUButterfly(on: root)
        addHCUStone(on: root)
        addHCUSoil(on: root)
        addHCUCloth(on: root)
        addHCUBase(on: root)
        addHCUShadow(on: root)
        polishSoftCrossTieBlockMossCrestMaterials(on: root)
    }

    private static func addHCUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHCUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCUBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrossTieBlockMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHCUStems(on root: SCNNode) {
        if root.childNode(withName: "htHCUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCUStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrossTieBlockMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHCULeaves(on root: SCNNode) {
        if root.childNode(withName: "htHCULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCULeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrossTieBlockMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHCUBees(on root: SCNNode) {
        if root.childNode(withName: "htHCUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCUBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrossTieBlockMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHCUDew(on root: SCNNode) {
        if root.childNode(withName: "htHCUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCUDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrossTieBlockMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHCUGrass(on root: SCNNode) {
        if root.childNode(withName: "htHCUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCUGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrossTieBlockMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHCUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHCUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCUButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrossTieBlockMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHCUStone(on root: SCNNode) {
        if root.childNode(withName: "htHCUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCUStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrossTieBlockMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHCUSoil(on root: SCNNode) {
        if root.childNode(withName: "htHCUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCUSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCrossTieBlockMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHCUCloth(on root: SCNNode) {
        if root.childNode(withName: "htHCUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCUCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCrossTieBlockMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHCUBase(on root: SCNNode) {
        if root.childNode(withName: "htHCUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCUBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCrossTieBlockMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHCUShadow(on root: SCNNode) {
        if root.childNode(withName: "htHCUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCUShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCrossTieBlockMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrossTieBlockMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
