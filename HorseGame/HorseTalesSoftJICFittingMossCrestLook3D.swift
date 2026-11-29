import SceneKit
import UIKit

/// Soft HT SoftJICFittingMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJICFittingMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCSBBlooms(on: root)
        addCSBStems(on: root)
        addCSBLeaves(on: root)
        addCSBBees(on: root)
        addCSBDew(on: root)
        addCSBGrass(on: root)
        addCSBButterfly(on: root)
        addCSBStone(on: root)
        addCSBSoil(on: root)
        addCSBCloth(on: root)
        addCSBBase(on: root)
        addCSBShadow(on: root)
        polishSoftJICFittingMossCrestMaterials(on: root)
    }

    private static func addCSBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCSBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSBBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softJICFittingMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCSBStems(on root: SCNNode) {
        if root.childNode(withName: "htCSBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSBStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softJICFittingMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCSBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCSBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSBLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softJICFittingMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCSBBees(on root: SCNNode) {
        if root.childNode(withName: "htCSBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSBBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softJICFittingMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCSBDew(on root: SCNNode) {
        if root.childNode(withName: "htCSBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSBDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softJICFittingMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCSBGrass(on root: SCNNode) {
        if root.childNode(withName: "htCSBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSBGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softJICFittingMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCSBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCSBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSBButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softJICFittingMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCSBStone(on root: SCNNode) {
        if root.childNode(withName: "htCSBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSBStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softJICFittingMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCSBSoil(on root: SCNNode) {
        if root.childNode(withName: "htCSBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSBSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softJICFittingMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCSBCloth(on root: SCNNode) {
        if root.childNode(withName: "htCSBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSBCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softJICFittingMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCSBBase(on root: SCNNode) {
        if root.childNode(withName: "htCSBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSBBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softJICFittingMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCSBShadow(on root: SCNNode) {
        if root.childNode(withName: "htCSBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSBShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softJICFittingMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJICFittingMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
