import SceneKit
import UIKit

/// Soft HT SoftCrestBannerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrestBannerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJVSBlooms(on: root)
        addJVSStems(on: root)
        addJVSLeaves(on: root)
        addJVSBees(on: root)
        addJVSDew(on: root)
        addJVSGrass(on: root)
        addJVSButterfly(on: root)
        addJVSStone(on: root)
        addJVSSoil(on: root)
        addJVSCloth(on: root)
        addJVSBase(on: root)
        addJVSShadow(on: root)
        polishSoftCrestBannerMossCrestMaterials(on: root)
    }

    private static func addJVSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJVSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVSBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrestBannerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJVSStems(on root: SCNNode) {
        if root.childNode(withName: "htJVSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVSStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrestBannerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJVSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJVSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVSLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrestBannerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJVSBees(on root: SCNNode) {
        if root.childNode(withName: "htJVSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVSBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrestBannerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJVSDew(on root: SCNNode) {
        if root.childNode(withName: "htJVSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVSDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrestBannerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJVSGrass(on root: SCNNode) {
        if root.childNode(withName: "htJVSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVSGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrestBannerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJVSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJVSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVSButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrestBannerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJVSStone(on root: SCNNode) {
        if root.childNode(withName: "htJVSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVSStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrestBannerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJVSSoil(on root: SCNNode) {
        if root.childNode(withName: "htJVSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVSSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCrestBannerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJVSCloth(on root: SCNNode) {
        if root.childNode(withName: "htJVSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVSCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCrestBannerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJVSBase(on root: SCNNode) {
        if root.childNode(withName: "htJVSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVSBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCrestBannerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJVSShadow(on root: SCNNode) {
        if root.childNode(withName: "htJVSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJVSShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCrestBannerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrestBannerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
