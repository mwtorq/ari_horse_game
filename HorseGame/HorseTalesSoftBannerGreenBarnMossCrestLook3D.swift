import SceneKit
import UIKit

/// Soft HT SoftBannerGreenBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBannerGreenBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addITXBlooms(on: root)
        addITXStems(on: root)
        addITXLeaves(on: root)
        addITXBees(on: root)
        addITXDew(on: root)
        addITXGrass(on: root)
        addITXButterfly(on: root)
        addITXStone(on: root)
        addITXSoil(on: root)
        addITXCloth(on: root)
        addITXBase(on: root)
        addITXShadow(on: root)
        polishSoftBannerGreenBarnMossCrestMaterials(on: root)
    }

    private static func addITXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htITXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITXBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBannerGreenBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addITXStems(on root: SCNNode) {
        if root.childNode(withName: "htITXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITXStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBannerGreenBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addITXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htITXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITXLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBannerGreenBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addITXBees(on root: SCNNode) {
        if root.childNode(withName: "htITXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITXBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBannerGreenBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addITXDew(on root: SCNNode) {
        if root.childNode(withName: "htITXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITXDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBannerGreenBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addITXGrass(on root: SCNNode) {
        if root.childNode(withName: "htITXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITXGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBannerGreenBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addITXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htITXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITXButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBannerGreenBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addITXStone(on root: SCNNode) {
        if root.childNode(withName: "htITXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITXStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBannerGreenBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addITXSoil(on root: SCNNode) {
        if root.childNode(withName: "htITXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITXSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBannerGreenBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addITXCloth(on root: SCNNode) {
        if root.childNode(withName: "htITXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITXCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBannerGreenBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addITXBase(on root: SCNNode) {
        if root.childNode(withName: "htITXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITXBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBannerGreenBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addITXShadow(on root: SCNNode) {
        if root.childNode(withName: "htITXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITXShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBannerGreenBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBannerGreenBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
