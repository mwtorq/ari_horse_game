import SceneKit
import UIKit

/// Soft HT SoftDosimeterBadgeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDosimeterBadgeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCMBBlooms(on: root)
        addCMBStems(on: root)
        addCMBLeaves(on: root)
        addCMBBees(on: root)
        addCMBDew(on: root)
        addCMBGrass(on: root)
        addCMBButterfly(on: root)
        addCMBStone(on: root)
        addCMBSoil(on: root)
        addCMBCloth(on: root)
        addCMBBase(on: root)
        addCMBShadow(on: root)
        polishSoftDosimeterBadgeMossCrestMaterials(on: root)
    }

    private static func addCMBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCMBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMBBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softDosimeterBadgeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCMBStems(on root: SCNNode) {
        if root.childNode(withName: "htCMBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMBStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softDosimeterBadgeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCMBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCMBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMBLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softDosimeterBadgeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCMBBees(on root: SCNNode) {
        if root.childNode(withName: "htCMBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMBBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softDosimeterBadgeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCMBDew(on root: SCNNode) {
        if root.childNode(withName: "htCMBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMBDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softDosimeterBadgeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCMBGrass(on root: SCNNode) {
        if root.childNode(withName: "htCMBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMBGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softDosimeterBadgeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCMBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCMBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMBButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softDosimeterBadgeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCMBStone(on root: SCNNode) {
        if root.childNode(withName: "htCMBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMBStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softDosimeterBadgeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCMBSoil(on root: SCNNode) {
        if root.childNode(withName: "htCMBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMBSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDosimeterBadgeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCMBCloth(on root: SCNNode) {
        if root.childNode(withName: "htCMBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMBCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDosimeterBadgeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCMBBase(on root: SCNNode) {
        if root.childNode(withName: "htCMBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMBBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDosimeterBadgeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCMBShadow(on root: SCNNode) {
        if root.childNode(withName: "htCMBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMBShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDosimeterBadgeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDosimeterBadgeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
