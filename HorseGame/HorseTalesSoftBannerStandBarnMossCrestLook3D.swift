import SceneKit
import UIKit

/// Soft HT SoftBannerStandBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBannerStandBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIUXBlooms(on: root)
        addIUXStems(on: root)
        addIUXLeaves(on: root)
        addIUXBees(on: root)
        addIUXDew(on: root)
        addIUXGrass(on: root)
        addIUXButterfly(on: root)
        addIUXStone(on: root)
        addIUXSoil(on: root)
        addIUXCloth(on: root)
        addIUXBase(on: root)
        addIUXShadow(on: root)
        polishSoftBannerStandBarnMossCrestMaterials(on: root)
    }

    private static func addIUXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIUXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUXBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBannerStandBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIUXStems(on root: SCNNode) {
        if root.childNode(withName: "htIUXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUXStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBannerStandBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIUXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIUXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUXLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBannerStandBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIUXBees(on root: SCNNode) {
        if root.childNode(withName: "htIUXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUXBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBannerStandBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIUXDew(on root: SCNNode) {
        if root.childNode(withName: "htIUXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUXDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBannerStandBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIUXGrass(on root: SCNNode) {
        if root.childNode(withName: "htIUXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUXGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBannerStandBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIUXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIUXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUXButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBannerStandBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIUXStone(on root: SCNNode) {
        if root.childNode(withName: "htIUXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUXStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBannerStandBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIUXSoil(on root: SCNNode) {
        if root.childNode(withName: "htIUXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUXSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBannerStandBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIUXCloth(on root: SCNNode) {
        if root.childNode(withName: "htIUXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUXCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBannerStandBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIUXBase(on root: SCNNode) {
        if root.childNode(withName: "htIUXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUXBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBannerStandBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIUXShadow(on root: SCNNode) {
        if root.childNode(withName: "htIUXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUXShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBannerStandBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBannerStandBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
