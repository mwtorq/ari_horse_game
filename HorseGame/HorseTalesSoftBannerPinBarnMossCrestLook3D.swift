import SceneKit
import UIKit

/// Soft HT SoftBannerPinBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBannerPinBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIUVBlooms(on: root)
        addIUVStems(on: root)
        addIUVLeaves(on: root)
        addIUVBees(on: root)
        addIUVDew(on: root)
        addIUVGrass(on: root)
        addIUVButterfly(on: root)
        addIUVStone(on: root)
        addIUVSoil(on: root)
        addIUVCloth(on: root)
        addIUVBase(on: root)
        addIUVShadow(on: root)
        polishSoftBannerPinBarnMossCrestMaterials(on: root)
    }

    private static func addIUVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIUVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUVBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softBannerPinBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIUVStems(on root: SCNNode) {
        if root.childNode(withName: "htIUVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUVStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softBannerPinBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIUVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIUVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUVLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softBannerPinBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIUVBees(on root: SCNNode) {
        if root.childNode(withName: "htIUVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUVBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softBannerPinBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIUVDew(on root: SCNNode) {
        if root.childNode(withName: "htIUVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUVDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softBannerPinBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIUVGrass(on root: SCNNode) {
        if root.childNode(withName: "htIUVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUVGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softBannerPinBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIUVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIUVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUVButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softBannerPinBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIUVStone(on root: SCNNode) {
        if root.childNode(withName: "htIUVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUVStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softBannerPinBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIUVSoil(on root: SCNNode) {
        if root.childNode(withName: "htIUVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUVSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBannerPinBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIUVCloth(on root: SCNNode) {
        if root.childNode(withName: "htIUVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUVCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBannerPinBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIUVBase(on root: SCNNode) {
        if root.childNode(withName: "htIUVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUVBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBannerPinBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIUVShadow(on root: SCNNode) {
        if root.childNode(withName: "htIUVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUVShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBannerPinBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBannerPinBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
