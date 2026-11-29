import SceneKit
import UIKit

/// Soft HT SoftGirthBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGirthBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHVUBlooms(on: root)
        addHVUStems(on: root)
        addHVULeaves(on: root)
        addHVUBees(on: root)
        addHVUDew(on: root)
        addHVUGrass(on: root)
        addHVUButterfly(on: root)
        addHVUStone(on: root)
        addHVUSoil(on: root)
        addHVUCloth(on: root)
        addHVUBase(on: root)
        addHVUShadow(on: root)
        polishSoftGirthBrushMossCrestMaterials(on: root)
    }

    private static func addHVUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHVUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVUBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softGirthBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHVUStems(on root: SCNNode) {
        if root.childNode(withName: "htHVUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVUStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softGirthBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHVULeaves(on root: SCNNode) {
        if root.childNode(withName: "htHVULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVULeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softGirthBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHVUBees(on root: SCNNode) {
        if root.childNode(withName: "htHVUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVUBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softGirthBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHVUDew(on root: SCNNode) {
        if root.childNode(withName: "htHVUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVUDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softGirthBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHVUGrass(on root: SCNNode) {
        if root.childNode(withName: "htHVUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVUGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softGirthBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHVUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHVUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVUButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softGirthBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHVUStone(on root: SCNNode) {
        if root.childNode(withName: "htHVUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVUStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softGirthBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHVUSoil(on root: SCNNode) {
        if root.childNode(withName: "htHVUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVUSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGirthBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHVUCloth(on root: SCNNode) {
        if root.childNode(withName: "htHVUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVUCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGirthBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHVUBase(on root: SCNNode) {
        if root.childNode(withName: "htHVUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVUBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGirthBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHVUShadow(on root: SCNNode) {
        if root.childNode(withName: "htHVUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVUShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGirthBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGirthBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
