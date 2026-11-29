import SceneKit
import UIKit

/// Soft HT SoftBannerBagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBannerBagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIUBBlooms(on: root)
        addIUBStems(on: root)
        addIUBLeaves(on: root)
        addIUBBees(on: root)
        addIUBDew(on: root)
        addIUBGrass(on: root)
        addIUBButterfly(on: root)
        addIUBStone(on: root)
        addIUBSoil(on: root)
        addIUBCloth(on: root)
        addIUBBase(on: root)
        addIUBShadow(on: root)
        polishSoftBannerBagBarnMossCrestMaterials(on: root)
    }

    private static func addIUBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIUBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUBBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softBannerBagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIUBStems(on root: SCNNode) {
        if root.childNode(withName: "htIUBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUBStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softBannerBagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIUBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIUBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUBLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softBannerBagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIUBBees(on root: SCNNode) {
        if root.childNode(withName: "htIUBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUBBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softBannerBagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIUBDew(on root: SCNNode) {
        if root.childNode(withName: "htIUBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUBDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softBannerBagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIUBGrass(on root: SCNNode) {
        if root.childNode(withName: "htIUBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUBGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softBannerBagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIUBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIUBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUBButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softBannerBagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIUBStone(on root: SCNNode) {
        if root.childNode(withName: "htIUBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUBStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softBannerBagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIUBSoil(on root: SCNNode) {
        if root.childNode(withName: "htIUBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUBSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBannerBagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIUBCloth(on root: SCNNode) {
        if root.childNode(withName: "htIUBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUBCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBannerBagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIUBBase(on root: SCNNode) {
        if root.childNode(withName: "htIUBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUBBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBannerBagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIUBShadow(on root: SCNNode) {
        if root.childNode(withName: "htIUBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUBShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBannerBagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBannerBagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
