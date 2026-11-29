import SceneKit
import UIKit

/// Soft HT SoftBannerShelfBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBannerShelfBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIUJBlooms(on: root)
        addIUJStems(on: root)
        addIUJLeaves(on: root)
        addIUJBees(on: root)
        addIUJDew(on: root)
        addIUJGrass(on: root)
        addIUJButterfly(on: root)
        addIUJStone(on: root)
        addIUJSoil(on: root)
        addIUJCloth(on: root)
        addIUJBase(on: root)
        addIUJShadow(on: root)
        polishSoftBannerShelfBarnMossCrestMaterials(on: root)
    }

    private static func addIUJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIUJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUJBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softBannerShelfBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIUJStems(on root: SCNNode) {
        if root.childNode(withName: "htIUJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUJStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softBannerShelfBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIUJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIUJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUJLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softBannerShelfBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIUJBees(on root: SCNNode) {
        if root.childNode(withName: "htIUJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUJBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softBannerShelfBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIUJDew(on root: SCNNode) {
        if root.childNode(withName: "htIUJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUJDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softBannerShelfBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIUJGrass(on root: SCNNode) {
        if root.childNode(withName: "htIUJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUJGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softBannerShelfBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIUJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIUJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUJButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softBannerShelfBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIUJStone(on root: SCNNode) {
        if root.childNode(withName: "htIUJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUJStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softBannerShelfBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIUJSoil(on root: SCNNode) {
        if root.childNode(withName: "htIUJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUJSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBannerShelfBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIUJCloth(on root: SCNNode) {
        if root.childNode(withName: "htIUJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUJCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBannerShelfBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIUJBase(on root: SCNNode) {
        if root.childNode(withName: "htIUJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUJBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBannerShelfBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIUJShadow(on root: SCNNode) {
        if root.childNode(withName: "htIUJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUJShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBannerShelfBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBannerShelfBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
