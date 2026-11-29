import SceneKit
import UIKit

/// Soft HT SoftBuckleBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBuckleBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKOUBlooms(on: root)
        addKOUStems(on: root)
        addKOULeaves(on: root)
        addKOUBees(on: root)
        addKOUDew(on: root)
        addKOUGrass(on: root)
        addKOUButterfly(on: root)
        addKOUStone(on: root)
        addKOUSoil(on: root)
        addKOUCloth(on: root)
        addKOUBase(on: root)
        addKOUShadow(on: root)
        polishSoftBuckleBrushMossCrestMaterials(on: root)
    }

    private static func addKOUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKOUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOUBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBuckleBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKOUStems(on root: SCNNode) {
        if root.childNode(withName: "htKOUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOUStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBuckleBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKOULeaves(on root: SCNNode) {
        if root.childNode(withName: "htKOULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOULeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBuckleBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKOUBees(on root: SCNNode) {
        if root.childNode(withName: "htKOUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOUBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBuckleBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKOUDew(on root: SCNNode) {
        if root.childNode(withName: "htKOUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOUDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBuckleBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKOUGrass(on root: SCNNode) {
        if root.childNode(withName: "htKOUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOUGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBuckleBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKOUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKOUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOUButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBuckleBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKOUStone(on root: SCNNode) {
        if root.childNode(withName: "htKOUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOUStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBuckleBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKOUSoil(on root: SCNNode) {
        if root.childNode(withName: "htKOUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOUSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBuckleBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKOUCloth(on root: SCNNode) {
        if root.childNode(withName: "htKOUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOUCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBuckleBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKOUBase(on root: SCNNode) {
        if root.childNode(withName: "htKOUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOUBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBuckleBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKOUShadow(on root: SCNNode) {
        if root.childNode(withName: "htKOUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOUShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBuckleBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBuckleBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
