import SceneKit
import UIKit

/// Soft HT SoftBannerFitBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBannerFitBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIUIBlooms(on: root)
        addIUIStems(on: root)
        addIUILeaves(on: root)
        addIUIBees(on: root)
        addIUIDew(on: root)
        addIUIGrass(on: root)
        addIUIButterfly(on: root)
        addIUIStone(on: root)
        addIUISoil(on: root)
        addIUICloth(on: root)
        addIUIBase(on: root)
        addIUIShadow(on: root)
        polishSoftBannerFitBarnMossCrestMaterials(on: root)
    }

    private static func addIUIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIUIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUIBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBannerFitBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIUIStems(on root: SCNNode) {
        if root.childNode(withName: "htIUIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUIStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBannerFitBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIUILeaves(on root: SCNNode) {
        if root.childNode(withName: "htIUILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUILeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBannerFitBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIUIBees(on root: SCNNode) {
        if root.childNode(withName: "htIUIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUIBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBannerFitBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIUIDew(on root: SCNNode) {
        if root.childNode(withName: "htIUIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUIDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBannerFitBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIUIGrass(on root: SCNNode) {
        if root.childNode(withName: "htIUIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUIGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBannerFitBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIUIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIUIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUIButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBannerFitBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIUIStone(on root: SCNNode) {
        if root.childNode(withName: "htIUIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUIStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBannerFitBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIUISoil(on root: SCNNode) {
        if root.childNode(withName: "htIUISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUISoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBannerFitBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIUICloth(on root: SCNNode) {
        if root.childNode(withName: "htIUICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUICloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBannerFitBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIUIBase(on root: SCNNode) {
        if root.childNode(withName: "htIUIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUIBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBannerFitBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIUIShadow(on root: SCNNode) {
        if root.childNode(withName: "htIUIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUIShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBannerFitBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBannerFitBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
