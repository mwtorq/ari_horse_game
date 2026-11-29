import SceneKit
import UIKit

/// Soft HT SoftBannerSignBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBannerSignBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIULBlooms(on: root)
        addIULStems(on: root)
        addIULLeaves(on: root)
        addIULBees(on: root)
        addIULDew(on: root)
        addIULGrass(on: root)
        addIULButterfly(on: root)
        addIULStone(on: root)
        addIULSoil(on: root)
        addIULCloth(on: root)
        addIULBase(on: root)
        addIULShadow(on: root)
        polishSoftBannerSignBarnMossCrestMaterials(on: root)
    }

    private static func addIULBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIULBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIULBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softBannerSignBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIULStems(on root: SCNNode) {
        if root.childNode(withName: "htIULStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIULStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softBannerSignBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIULLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIULLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIULLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softBannerSignBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIULBees(on root: SCNNode) {
        if root.childNode(withName: "htIULBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIULBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softBannerSignBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIULDew(on root: SCNNode) {
        if root.childNode(withName: "htIULDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIULDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softBannerSignBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIULGrass(on root: SCNNode) {
        if root.childNode(withName: "htIULGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIULGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softBannerSignBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIULButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIULButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIULButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softBannerSignBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIULStone(on root: SCNNode) {
        if root.childNode(withName: "htIULStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIULStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softBannerSignBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIULSoil(on root: SCNNode) {
        if root.childNode(withName: "htIULSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIULSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBannerSignBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIULCloth(on root: SCNNode) {
        if root.childNode(withName: "htIULCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIULCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBannerSignBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIULBase(on root: SCNNode) {
        if root.childNode(withName: "htIULBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIULBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBannerSignBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIULShadow(on root: SCNNode) {
        if root.childNode(withName: "htIULShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIULShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBannerSignBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBannerSignBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
