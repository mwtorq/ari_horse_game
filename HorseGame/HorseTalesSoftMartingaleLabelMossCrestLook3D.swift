import SceneKit
import UIKit

/// Soft HT SoftMartingaleLabelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMartingaleLabelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHYBBlooms(on: root)
        addHYBStems(on: root)
        addHYBLeaves(on: root)
        addHYBBees(on: root)
        addHYBDew(on: root)
        addHYBGrass(on: root)
        addHYBButterfly(on: root)
        addHYBStone(on: root)
        addHYBSoil(on: root)
        addHYBCloth(on: root)
        addHYBBase(on: root)
        addHYBShadow(on: root)
        polishSoftMartingaleLabelMossCrestMaterials(on: root)
    }

    private static func addHYBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHYBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYBBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softMartingaleLabelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHYBStems(on root: SCNNode) {
        if root.childNode(withName: "htHYBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYBStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softMartingaleLabelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHYBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHYBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYBLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softMartingaleLabelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHYBBees(on root: SCNNode) {
        if root.childNode(withName: "htHYBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYBBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softMartingaleLabelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHYBDew(on root: SCNNode) {
        if root.childNode(withName: "htHYBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYBDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softMartingaleLabelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHYBGrass(on root: SCNNode) {
        if root.childNode(withName: "htHYBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYBGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softMartingaleLabelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHYBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHYBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYBButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softMartingaleLabelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHYBStone(on root: SCNNode) {
        if root.childNode(withName: "htHYBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYBStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softMartingaleLabelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHYBSoil(on root: SCNNode) {
        if root.childNode(withName: "htHYBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYBSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMartingaleLabelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHYBCloth(on root: SCNNode) {
        if root.childNode(withName: "htHYBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYBCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMartingaleLabelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHYBBase(on root: SCNNode) {
        if root.childNode(withName: "htHYBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYBBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMartingaleLabelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHYBShadow(on root: SCNNode) {
        if root.childNode(withName: "htHYBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHYBShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMartingaleLabelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMartingaleLabelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
