import SceneKit
import UIKit

/// Soft HT SoftBannerClockBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBannerClockBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIUMBlooms(on: root)
        addIUMStems(on: root)
        addIUMLeaves(on: root)
        addIUMBees(on: root)
        addIUMDew(on: root)
        addIUMGrass(on: root)
        addIUMButterfly(on: root)
        addIUMStone(on: root)
        addIUMSoil(on: root)
        addIUMCloth(on: root)
        addIUMBase(on: root)
        addIUMShadow(on: root)
        polishSoftBannerClockBarnMossCrestMaterials(on: root)
    }

    private static func addIUMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIUMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUMBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBannerClockBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIUMStems(on root: SCNNode) {
        if root.childNode(withName: "htIUMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUMStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBannerClockBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIUMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIUMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUMLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBannerClockBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIUMBees(on root: SCNNode) {
        if root.childNode(withName: "htIUMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUMBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBannerClockBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIUMDew(on root: SCNNode) {
        if root.childNode(withName: "htIUMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUMDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBannerClockBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIUMGrass(on root: SCNNode) {
        if root.childNode(withName: "htIUMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUMGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBannerClockBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIUMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIUMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUMButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBannerClockBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIUMStone(on root: SCNNode) {
        if root.childNode(withName: "htIUMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUMStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBannerClockBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIUMSoil(on root: SCNNode) {
        if root.childNode(withName: "htIUMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUMSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBannerClockBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIUMCloth(on root: SCNNode) {
        if root.childNode(withName: "htIUMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUMCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBannerClockBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIUMBase(on root: SCNNode) {
        if root.childNode(withName: "htIUMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUMBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBannerClockBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIUMShadow(on root: SCNNode) {
        if root.childNode(withName: "htIUMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUMShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBannerClockBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBannerClockBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
