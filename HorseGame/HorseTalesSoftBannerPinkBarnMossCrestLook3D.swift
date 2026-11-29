import SceneKit
import UIKit

/// Soft HT SoftBannerPinkBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBannerPinkBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addITWBlooms(on: root)
        addITWStems(on: root)
        addITWLeaves(on: root)
        addITWBees(on: root)
        addITWDew(on: root)
        addITWGrass(on: root)
        addITWButterfly(on: root)
        addITWStone(on: root)
        addITWSoil(on: root)
        addITWCloth(on: root)
        addITWBase(on: root)
        addITWShadow(on: root)
        polishSoftBannerPinkBarnMossCrestMaterials(on: root)
    }

    private static func addITWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htITWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITWBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBannerPinkBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addITWStems(on root: SCNNode) {
        if root.childNode(withName: "htITWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITWStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBannerPinkBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addITWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htITWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITWLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBannerPinkBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addITWBees(on root: SCNNode) {
        if root.childNode(withName: "htITWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITWBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBannerPinkBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addITWDew(on root: SCNNode) {
        if root.childNode(withName: "htITWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITWDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBannerPinkBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addITWGrass(on root: SCNNode) {
        if root.childNode(withName: "htITWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITWGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBannerPinkBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addITWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htITWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITWButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBannerPinkBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addITWStone(on root: SCNNode) {
        if root.childNode(withName: "htITWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITWStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBannerPinkBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addITWSoil(on root: SCNNode) {
        if root.childNode(withName: "htITWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITWSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBannerPinkBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addITWCloth(on root: SCNNode) {
        if root.childNode(withName: "htITWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITWCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBannerPinkBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addITWBase(on root: SCNNode) {
        if root.childNode(withName: "htITWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITWBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBannerPinkBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addITWShadow(on root: SCNNode) {
        if root.childNode(withName: "htITWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITWShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBannerPinkBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBannerPinkBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
