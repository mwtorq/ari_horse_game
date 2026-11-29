import SceneKit
import UIKit

/// Soft HT SoftBannerDryBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBannerDryBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIUPBlooms(on: root)
        addIUPStems(on: root)
        addIUPLeaves(on: root)
        addIUPBees(on: root)
        addIUPDew(on: root)
        addIUPGrass(on: root)
        addIUPButterfly(on: root)
        addIUPStone(on: root)
        addIUPSoil(on: root)
        addIUPCloth(on: root)
        addIUPBase(on: root)
        addIUPShadow(on: root)
        polishSoftBannerDryBarnMossCrestMaterials(on: root)
    }

    private static func addIUPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIUPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUPBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBannerDryBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIUPStems(on root: SCNNode) {
        if root.childNode(withName: "htIUPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUPStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBannerDryBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIUPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIUPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUPLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBannerDryBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIUPBees(on root: SCNNode) {
        if root.childNode(withName: "htIUPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUPBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBannerDryBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIUPDew(on root: SCNNode) {
        if root.childNode(withName: "htIUPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUPDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBannerDryBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIUPGrass(on root: SCNNode) {
        if root.childNode(withName: "htIUPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUPGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBannerDryBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIUPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIUPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUPButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBannerDryBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIUPStone(on root: SCNNode) {
        if root.childNode(withName: "htIUPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUPStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBannerDryBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIUPSoil(on root: SCNNode) {
        if root.childNode(withName: "htIUPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUPSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBannerDryBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIUPCloth(on root: SCNNode) {
        if root.childNode(withName: "htIUPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUPCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBannerDryBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIUPBase(on root: SCNNode) {
        if root.childNode(withName: "htIUPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUPBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBannerDryBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIUPShadow(on root: SCNNode) {
        if root.childNode(withName: "htIUPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUPShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBannerDryBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBannerDryBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
