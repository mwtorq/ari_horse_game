import SceneKit
import UIKit

/// Soft HT SoftBannerPegBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBannerPegBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIUKBlooms(on: root)
        addIUKStems(on: root)
        addIUKLeaves(on: root)
        addIUKBees(on: root)
        addIUKDew(on: root)
        addIUKGrass(on: root)
        addIUKButterfly(on: root)
        addIUKStone(on: root)
        addIUKSoil(on: root)
        addIUKCloth(on: root)
        addIUKBase(on: root)
        addIUKShadow(on: root)
        polishSoftBannerPegBarnMossCrestMaterials(on: root)
    }

    private static func addIUKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIUKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUKBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBannerPegBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIUKStems(on root: SCNNode) {
        if root.childNode(withName: "htIUKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUKStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBannerPegBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIUKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIUKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUKLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBannerPegBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIUKBees(on root: SCNNode) {
        if root.childNode(withName: "htIUKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUKBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBannerPegBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIUKDew(on root: SCNNode) {
        if root.childNode(withName: "htIUKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUKDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBannerPegBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIUKGrass(on root: SCNNode) {
        if root.childNode(withName: "htIUKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUKGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBannerPegBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIUKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIUKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUKButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBannerPegBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIUKStone(on root: SCNNode) {
        if root.childNode(withName: "htIUKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUKStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBannerPegBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIUKSoil(on root: SCNNode) {
        if root.childNode(withName: "htIUKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUKSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBannerPegBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIUKCloth(on root: SCNNode) {
        if root.childNode(withName: "htIUKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUKCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBannerPegBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIUKBase(on root: SCNNode) {
        if root.childNode(withName: "htIUKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUKBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBannerPegBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIUKShadow(on root: SCNNode) {
        if root.childNode(withName: "htIUKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUKShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBannerPegBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBannerPegBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
