import SceneKit
import UIKit

/// Soft HT SoftBarStockRackMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarStockRackMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCEBBlooms(on: root)
        addCEBStems(on: root)
        addCEBLeaves(on: root)
        addCEBBees(on: root)
        addCEBDew(on: root)
        addCEBGrass(on: root)
        addCEBButterfly(on: root)
        addCEBStone(on: root)
        addCEBSoil(on: root)
        addCEBCloth(on: root)
        addCEBBase(on: root)
        addCEBShadow(on: root)
        polishSoftBarStockRackMossCrestMaterials(on: root)
    }

    private static func addCEBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCEBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEBBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarStockRackMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCEBStems(on root: SCNNode) {
        if root.childNode(withName: "htCEBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEBStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarStockRackMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCEBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCEBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEBLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarStockRackMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCEBBees(on root: SCNNode) {
        if root.childNode(withName: "htCEBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEBBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarStockRackMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCEBDew(on root: SCNNode) {
        if root.childNode(withName: "htCEBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEBDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarStockRackMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCEBGrass(on root: SCNNode) {
        if root.childNode(withName: "htCEBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEBGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarStockRackMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCEBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCEBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEBButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarStockRackMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCEBStone(on root: SCNNode) {
        if root.childNode(withName: "htCEBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEBStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarStockRackMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCEBSoil(on root: SCNNode) {
        if root.childNode(withName: "htCEBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEBSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBarStockRackMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCEBCloth(on root: SCNNode) {
        if root.childNode(withName: "htCEBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEBCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBarStockRackMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCEBBase(on root: SCNNode) {
        if root.childNode(withName: "htCEBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEBBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBarStockRackMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCEBShadow(on root: SCNNode) {
        if root.childNode(withName: "htCEBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEBShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBarStockRackMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarStockRackMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
