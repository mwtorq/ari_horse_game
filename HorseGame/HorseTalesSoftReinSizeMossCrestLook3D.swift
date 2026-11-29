import SceneKit
import UIKit

/// Soft HT SoftReinSizeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftReinSizeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHUUBlooms(on: root)
        addHUUStems(on: root)
        addHUULeaves(on: root)
        addHUUBees(on: root)
        addHUUDew(on: root)
        addHUUGrass(on: root)
        addHUUButterfly(on: root)
        addHUUStone(on: root)
        addHUUSoil(on: root)
        addHUUCloth(on: root)
        addHUUBase(on: root)
        addHUUShadow(on: root)
        polishSoftReinSizeMossCrestMaterials(on: root)
    }

    private static func addHUUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHUUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUUBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softReinSizeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHUUStems(on root: SCNNode) {
        if root.childNode(withName: "htHUUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUUStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softReinSizeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHUULeaves(on root: SCNNode) {
        if root.childNode(withName: "htHUULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUULeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softReinSizeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHUUBees(on root: SCNNode) {
        if root.childNode(withName: "htHUUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUUBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softReinSizeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHUUDew(on root: SCNNode) {
        if root.childNode(withName: "htHUUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUUDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softReinSizeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHUUGrass(on root: SCNNode) {
        if root.childNode(withName: "htHUUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUUGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softReinSizeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHUUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHUUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUUButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softReinSizeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHUUStone(on root: SCNNode) {
        if root.childNode(withName: "htHUUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUUStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softReinSizeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHUUSoil(on root: SCNNode) {
        if root.childNode(withName: "htHUUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUUSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softReinSizeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHUUCloth(on root: SCNNode) {
        if root.childNode(withName: "htHUUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUUCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softReinSizeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHUUBase(on root: SCNNode) {
        if root.childNode(withName: "htHUUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUUBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softReinSizeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHUUShadow(on root: SCNNode) {
        if root.childNode(withName: "htHUUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUUShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softReinSizeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftReinSizeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
