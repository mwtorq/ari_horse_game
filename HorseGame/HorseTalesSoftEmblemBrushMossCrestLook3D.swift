import SceneKit
import UIKit

/// Soft HT SoftEmblemBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEmblemBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJTWBlooms(on: root)
        addJTWStems(on: root)
        addJTWLeaves(on: root)
        addJTWBees(on: root)
        addJTWDew(on: root)
        addJTWGrass(on: root)
        addJTWButterfly(on: root)
        addJTWStone(on: root)
        addJTWSoil(on: root)
        addJTWCloth(on: root)
        addJTWBase(on: root)
        addJTWShadow(on: root)
        polishSoftEmblemBrushMossCrestMaterials(on: root)
    }

    private static func addJTWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJTWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTWBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softEmblemBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJTWStems(on root: SCNNode) {
        if root.childNode(withName: "htJTWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTWStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softEmblemBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJTWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJTWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTWLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softEmblemBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJTWBees(on root: SCNNode) {
        if root.childNode(withName: "htJTWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTWBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softEmblemBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJTWDew(on root: SCNNode) {
        if root.childNode(withName: "htJTWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTWDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softEmblemBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJTWGrass(on root: SCNNode) {
        if root.childNode(withName: "htJTWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTWGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softEmblemBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJTWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJTWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTWButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softEmblemBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJTWStone(on root: SCNNode) {
        if root.childNode(withName: "htJTWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTWStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softEmblemBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJTWSoil(on root: SCNNode) {
        if root.childNode(withName: "htJTWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTWSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softEmblemBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJTWCloth(on root: SCNNode) {
        if root.childNode(withName: "htJTWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTWCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softEmblemBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJTWBase(on root: SCNNode) {
        if root.childNode(withName: "htJTWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTWBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softEmblemBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJTWShadow(on root: SCNNode) {
        if root.childNode(withName: "htJTWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTWShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softEmblemBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEmblemBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
