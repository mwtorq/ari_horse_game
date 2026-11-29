import SceneKit
import UIKit

/// Soft HT SoftDressageSaddleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDressageSaddleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAXMBlooms(on: root)
        addAXMStems(on: root)
        addAXMLeaves(on: root)
        addAXMBees(on: root)
        addAXMDew(on: root)
        addAXMGrass(on: root)
        addAXMButterfly(on: root)
        addAXMStone(on: root)
        addAXMSoil(on: root)
        addAXMCloth(on: root)
        addAXMBase(on: root)
        addAXMShadow(on: root)
        polishSoftDressageSaddleMossCrestMaterials(on: root)
    }

    private static func addAXMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAXMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXMBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softDressageSaddleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAXMStems(on root: SCNNode) {
        if root.childNode(withName: "htAXMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXMStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softDressageSaddleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAXMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAXMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXMLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softDressageSaddleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAXMBees(on root: SCNNode) {
        if root.childNode(withName: "htAXMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXMBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softDressageSaddleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAXMDew(on root: SCNNode) {
        if root.childNode(withName: "htAXMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXMDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softDressageSaddleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAXMGrass(on root: SCNNode) {
        if root.childNode(withName: "htAXMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXMGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softDressageSaddleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAXMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAXMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXMButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softDressageSaddleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAXMStone(on root: SCNNode) {
        if root.childNode(withName: "htAXMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXMStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softDressageSaddleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAXMSoil(on root: SCNNode) {
        if root.childNode(withName: "htAXMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXMSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDressageSaddleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAXMCloth(on root: SCNNode) {
        if root.childNode(withName: "htAXMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXMCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDressageSaddleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAXMBase(on root: SCNNode) {
        if root.childNode(withName: "htAXMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXMBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDressageSaddleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAXMShadow(on root: SCNNode) {
        if root.childNode(withName: "htAXMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXMShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDressageSaddleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDressageSaddleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
