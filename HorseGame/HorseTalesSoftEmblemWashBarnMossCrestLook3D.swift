import SceneKit
import UIKit

/// Soft HT SoftEmblemWashBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEmblemWashBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJUIBlooms(on: root)
        addJUIStems(on: root)
        addJUILeaves(on: root)
        addJUIBees(on: root)
        addJUIDew(on: root)
        addJUIGrass(on: root)
        addJUIButterfly(on: root)
        addJUIStone(on: root)
        addJUISoil(on: root)
        addJUICloth(on: root)
        addJUIBase(on: root)
        addJUIShadow(on: root)
        polishSoftEmblemWashBarnMossCrestMaterials(on: root)
    }

    private static func addJUIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJUIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUIBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softEmblemWashBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJUIStems(on root: SCNNode) {
        if root.childNode(withName: "htJUIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUIStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softEmblemWashBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJUILeaves(on root: SCNNode) {
        if root.childNode(withName: "htJUILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUILeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softEmblemWashBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJUIBees(on root: SCNNode) {
        if root.childNode(withName: "htJUIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUIBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softEmblemWashBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJUIDew(on root: SCNNode) {
        if root.childNode(withName: "htJUIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUIDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softEmblemWashBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJUIGrass(on root: SCNNode) {
        if root.childNode(withName: "htJUIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUIGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softEmblemWashBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJUIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJUIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUIButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softEmblemWashBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJUIStone(on root: SCNNode) {
        if root.childNode(withName: "htJUIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUIStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softEmblemWashBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJUISoil(on root: SCNNode) {
        if root.childNode(withName: "htJUISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUISoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEmblemWashBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJUICloth(on root: SCNNode) {
        if root.childNode(withName: "htJUICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUICloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEmblemWashBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJUIBase(on root: SCNNode) {
        if root.childNode(withName: "htJUIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUIBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEmblemWashBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJUIShadow(on root: SCNNode) {
        if root.childNode(withName: "htJUIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUIShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEmblemWashBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEmblemWashBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
