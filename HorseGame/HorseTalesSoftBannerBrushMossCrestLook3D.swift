import SceneKit
import UIKit

/// Soft HT SoftBannerBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBannerBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIUCBlooms(on: root)
        addIUCStems(on: root)
        addIUCLeaves(on: root)
        addIUCBees(on: root)
        addIUCDew(on: root)
        addIUCGrass(on: root)
        addIUCButterfly(on: root)
        addIUCStone(on: root)
        addIUCSoil(on: root)
        addIUCCloth(on: root)
        addIUCBase(on: root)
        addIUCShadow(on: root)
        polishSoftBannerBrushMossCrestMaterials(on: root)
    }

    private static func addIUCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIUCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUCBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBannerBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIUCStems(on root: SCNNode) {
        if root.childNode(withName: "htIUCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUCStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBannerBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIUCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIUCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUCLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBannerBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIUCBees(on root: SCNNode) {
        if root.childNode(withName: "htIUCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUCBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBannerBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIUCDew(on root: SCNNode) {
        if root.childNode(withName: "htIUCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUCDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBannerBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIUCGrass(on root: SCNNode) {
        if root.childNode(withName: "htIUCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUCGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBannerBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIUCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIUCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUCButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBannerBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIUCStone(on root: SCNNode) {
        if root.childNode(withName: "htIUCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUCStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBannerBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIUCSoil(on root: SCNNode) {
        if root.childNode(withName: "htIUCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUCSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBannerBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIUCCloth(on root: SCNNode) {
        if root.childNode(withName: "htIUCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUCCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBannerBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIUCBase(on root: SCNNode) {
        if root.childNode(withName: "htIUCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUCBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBannerBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIUCShadow(on root: SCNNode) {
        if root.childNode(withName: "htIUCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUCShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBannerBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBannerBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
