import SceneKit
import UIKit

/// Soft HT SoftBannerFoldBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBannerFoldBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIURBlooms(on: root)
        addIURStems(on: root)
        addIURLeaves(on: root)
        addIURBees(on: root)
        addIURDew(on: root)
        addIURGrass(on: root)
        addIURButterfly(on: root)
        addIURStone(on: root)
        addIURSoil(on: root)
        addIURCloth(on: root)
        addIURBase(on: root)
        addIURShadow(on: root)
        polishSoftBannerFoldBarnMossCrestMaterials(on: root)
    }

    private static func addIURBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIURBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIURBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBannerFoldBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIURStems(on root: SCNNode) {
        if root.childNode(withName: "htIURStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIURStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBannerFoldBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIURLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIURLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIURLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBannerFoldBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIURBees(on root: SCNNode) {
        if root.childNode(withName: "htIURBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIURBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBannerFoldBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIURDew(on root: SCNNode) {
        if root.childNode(withName: "htIURDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIURDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBannerFoldBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIURGrass(on root: SCNNode) {
        if root.childNode(withName: "htIURGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIURGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBannerFoldBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIURButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIURButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIURButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBannerFoldBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIURStone(on root: SCNNode) {
        if root.childNode(withName: "htIURStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIURStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBannerFoldBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIURSoil(on root: SCNNode) {
        if root.childNode(withName: "htIURSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIURSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBannerFoldBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIURCloth(on root: SCNNode) {
        if root.childNode(withName: "htIURCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIURCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBannerFoldBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIURBase(on root: SCNNode) {
        if root.childNode(withName: "htIURBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIURBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBannerFoldBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIURShadow(on root: SCNNode) {
        if root.childNode(withName: "htIURShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIURShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBannerFoldBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBannerFoldBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
