import SceneKit
import UIKit

/// Soft HT SoftLaurelBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLaurelBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJDWBlooms(on: root)
        addJDWStems(on: root)
        addJDWLeaves(on: root)
        addJDWBees(on: root)
        addJDWDew(on: root)
        addJDWGrass(on: root)
        addJDWButterfly(on: root)
        addJDWStone(on: root)
        addJDWSoil(on: root)
        addJDWCloth(on: root)
        addJDWBase(on: root)
        addJDWShadow(on: root)
        polishSoftLaurelBrushMossCrestMaterials(on: root)
    }

    private static func addJDWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJDWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDWBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softLaurelBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJDWStems(on root: SCNNode) {
        if root.childNode(withName: "htJDWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDWStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softLaurelBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJDWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJDWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDWLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softLaurelBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJDWBees(on root: SCNNode) {
        if root.childNode(withName: "htJDWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDWBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softLaurelBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJDWDew(on root: SCNNode) {
        if root.childNode(withName: "htJDWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDWDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softLaurelBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJDWGrass(on root: SCNNode) {
        if root.childNode(withName: "htJDWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDWGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softLaurelBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJDWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJDWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDWButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softLaurelBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJDWStone(on root: SCNNode) {
        if root.childNode(withName: "htJDWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDWStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softLaurelBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJDWSoil(on root: SCNNode) {
        if root.childNode(withName: "htJDWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDWSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLaurelBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJDWCloth(on root: SCNNode) {
        if root.childNode(withName: "htJDWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDWCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLaurelBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJDWBase(on root: SCNNode) {
        if root.childNode(withName: "htJDWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDWBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLaurelBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJDWShadow(on root: SCNNode) {
        if root.childNode(withName: "htJDWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDWShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLaurelBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLaurelBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
