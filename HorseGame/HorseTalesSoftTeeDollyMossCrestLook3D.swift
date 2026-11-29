import SceneKit
import UIKit

/// Soft HT SoftTeeDollyMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTeeDollyMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEUIBlooms(on: root)
        addEUIStems(on: root)
        addEUILeaves(on: root)
        addEUIBees(on: root)
        addEUIDew(on: root)
        addEUIGrass(on: root)
        addEUIButterfly(on: root)
        addEUIStone(on: root)
        addEUISoil(on: root)
        addEUICloth(on: root)
        addEUIBase(on: root)
        addEUIShadow(on: root)
        polishSoftTeeDollyMossCrestMaterials(on: root)
    }

    private static func addEUIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEUIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUIBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softTeeDollyMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEUIStems(on root: SCNNode) {
        if root.childNode(withName: "htEUIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUIStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softTeeDollyMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEUILeaves(on root: SCNNode) {
        if root.childNode(withName: "htEUILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUILeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softTeeDollyMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEUIBees(on root: SCNNode) {
        if root.childNode(withName: "htEUIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUIBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softTeeDollyMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEUIDew(on root: SCNNode) {
        if root.childNode(withName: "htEUIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUIDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softTeeDollyMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEUIGrass(on root: SCNNode) {
        if root.childNode(withName: "htEUIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUIGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softTeeDollyMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEUIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEUIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUIButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softTeeDollyMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEUIStone(on root: SCNNode) {
        if root.childNode(withName: "htEUIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUIStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softTeeDollyMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEUISoil(on root: SCNNode) {
        if root.childNode(withName: "htEUISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUISoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTeeDollyMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEUICloth(on root: SCNNode) {
        if root.childNode(withName: "htEUICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUICloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTeeDollyMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEUIBase(on root: SCNNode) {
        if root.childNode(withName: "htEUIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUIBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTeeDollyMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEUIShadow(on root: SCNNode) {
        if root.childNode(withName: "htEUIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEUIShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTeeDollyMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTeeDollyMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
