import SceneKit
import UIKit

/// Soft HT SoftBannerTrayBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBannerTrayBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIUWBlooms(on: root)
        addIUWStems(on: root)
        addIUWLeaves(on: root)
        addIUWBees(on: root)
        addIUWDew(on: root)
        addIUWGrass(on: root)
        addIUWButterfly(on: root)
        addIUWStone(on: root)
        addIUWSoil(on: root)
        addIUWCloth(on: root)
        addIUWBase(on: root)
        addIUWShadow(on: root)
        polishSoftBannerTrayBarnMossCrestMaterials(on: root)
    }

    private static func addIUWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIUWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUWBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBannerTrayBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIUWStems(on root: SCNNode) {
        if root.childNode(withName: "htIUWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUWStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBannerTrayBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIUWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIUWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUWLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBannerTrayBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIUWBees(on root: SCNNode) {
        if root.childNode(withName: "htIUWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUWBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBannerTrayBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIUWDew(on root: SCNNode) {
        if root.childNode(withName: "htIUWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUWDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBannerTrayBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIUWGrass(on root: SCNNode) {
        if root.childNode(withName: "htIUWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUWGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBannerTrayBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIUWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIUWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUWButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBannerTrayBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIUWStone(on root: SCNNode) {
        if root.childNode(withName: "htIUWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUWStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBannerTrayBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIUWSoil(on root: SCNNode) {
        if root.childNode(withName: "htIUWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUWSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBannerTrayBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIUWCloth(on root: SCNNode) {
        if root.childNode(withName: "htIUWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUWCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBannerTrayBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIUWBase(on root: SCNNode) {
        if root.childNode(withName: "htIUWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUWBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBannerTrayBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIUWShadow(on root: SCNNode) {
        if root.childNode(withName: "htIUWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUWShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBannerTrayBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBannerTrayBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
