import SceneKit
import UIKit

/// Soft HT SoftJacketBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJacketBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIJBBlooms(on: root)
        addIJBStems(on: root)
        addIJBLeaves(on: root)
        addIJBBees(on: root)
        addIJBDew(on: root)
        addIJBGrass(on: root)
        addIJBButterfly(on: root)
        addIJBStone(on: root)
        addIJBSoil(on: root)
        addIJBCloth(on: root)
        addIJBBase(on: root)
        addIJBShadow(on: root)
        polishSoftJacketBrushMossCrestMaterials(on: root)
    }

    private static func addIJBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIJBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJBBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softJacketBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIJBStems(on root: SCNNode) {
        if root.childNode(withName: "htIJBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJBStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softJacketBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIJBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIJBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJBLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softJacketBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIJBBees(on root: SCNNode) {
        if root.childNode(withName: "htIJBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJBBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softJacketBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIJBDew(on root: SCNNode) {
        if root.childNode(withName: "htIJBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJBDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softJacketBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIJBGrass(on root: SCNNode) {
        if root.childNode(withName: "htIJBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJBGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softJacketBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIJBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIJBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJBButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softJacketBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIJBStone(on root: SCNNode) {
        if root.childNode(withName: "htIJBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJBStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softJacketBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIJBSoil(on root: SCNNode) {
        if root.childNode(withName: "htIJBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJBSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softJacketBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIJBCloth(on root: SCNNode) {
        if root.childNode(withName: "htIJBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJBCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softJacketBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIJBBase(on root: SCNNode) {
        if root.childNode(withName: "htIJBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJBBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softJacketBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIJBShadow(on root: SCNNode) {
        if root.childNode(withName: "htIJBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJBShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softJacketBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJacketBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
