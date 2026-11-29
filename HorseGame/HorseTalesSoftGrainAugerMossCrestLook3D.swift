import SceneKit
import UIKit

/// Soft HT SoftGrainAugerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGrainAugerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCBBBlooms(on: root)
        addCBBStems(on: root)
        addCBBLeaves(on: root)
        addCBBBees(on: root)
        addCBBDew(on: root)
        addCBBGrass(on: root)
        addCBBButterfly(on: root)
        addCBBStone(on: root)
        addCBBSoil(on: root)
        addCBBCloth(on: root)
        addCBBBase(on: root)
        addCBBShadow(on: root)
        polishSoftGrainAugerMossCrestMaterials(on: root)
    }

    private static func addCBBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCBBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBBBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softGrainAugerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCBBStems(on root: SCNNode) {
        if root.childNode(withName: "htCBBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBBStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softGrainAugerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCBBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCBBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBBLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softGrainAugerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCBBBees(on root: SCNNode) {
        if root.childNode(withName: "htCBBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBBBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softGrainAugerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCBBDew(on root: SCNNode) {
        if root.childNode(withName: "htCBBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBBDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softGrainAugerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCBBGrass(on root: SCNNode) {
        if root.childNode(withName: "htCBBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBBGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softGrainAugerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCBBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCBBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBBButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softGrainAugerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCBBStone(on root: SCNNode) {
        if root.childNode(withName: "htCBBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBBStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softGrainAugerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCBBSoil(on root: SCNNode) {
        if root.childNode(withName: "htCBBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBBSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGrainAugerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCBBCloth(on root: SCNNode) {
        if root.childNode(withName: "htCBBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBBCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGrainAugerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCBBBase(on root: SCNNode) {
        if root.childNode(withName: "htCBBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBBBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGrainAugerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCBBShadow(on root: SCNNode) {
        if root.childNode(withName: "htCBBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBBShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGrainAugerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGrainAugerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
