import SceneKit
import UIKit

/// Soft HT SoftWaterTroughMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWaterTroughMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSqxBlooms(on: root)
        addSqxStems(on: root)
        addSqxLeaves(on: root)
        addSqxBees(on: root)
        addSqxDew(on: root)
        addSqxGrass(on: root)
        addSqxButterfly(on: root)
        addSqxStone(on: root)
        addSqxSoil(on: root)
        addSqxCloth(on: root)
        addSqxBase(on: root)
        addSqxShadow(on: root)
        polishSoftWaterTroughMossCrestMaterials(on: root)
    }

    private static func addSqxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSqxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqxBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softWaterTroughMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSqxStems(on root: SCNNode) {
        if root.childNode(withName: "htSqxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqxStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softWaterTroughMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSqxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSqxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqxLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softWaterTroughMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSqxBees(on root: SCNNode) {
        if root.childNode(withName: "htSqxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqxBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softWaterTroughMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSqxDew(on root: SCNNode) {
        if root.childNode(withName: "htSqxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqxDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softWaterTroughMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSqxGrass(on root: SCNNode) {
        if root.childNode(withName: "htSqxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqxGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softWaterTroughMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSqxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSqxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqxButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softWaterTroughMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSqxStone(on root: SCNNode) {
        if root.childNode(withName: "htSqxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqxStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softWaterTroughMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSqxSoil(on root: SCNNode) {
        if root.childNode(withName: "htSqxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqxSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWaterTroughMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSqxCloth(on root: SCNNode) {
        if root.childNode(withName: "htSqxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqxCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWaterTroughMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSqxBase(on root: SCNNode) {
        if root.childNode(withName: "htSqxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqxBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWaterTroughMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSqxShadow(on root: SCNNode) {
        if root.childNode(withName: "htSqxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqxShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWaterTroughMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWaterTroughMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
