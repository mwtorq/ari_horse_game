import SceneKit
import UIKit

/// Soft HT SoftChampionBannerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChampionBannerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJCABlooms(on: root)
        addJCAStems(on: root)
        addJCALeaves(on: root)
        addJCABees(on: root)
        addJCADew(on: root)
        addJCAGrass(on: root)
        addJCAButterfly(on: root)
        addJCAStone(on: root)
        addJCASoil(on: root)
        addJCACloth(on: root)
        addJCABase(on: root)
        addJCAShadow(on: root)
        polishSoftChampionBannerMossCrestMaterials(on: root)
    }

    private static func addJCABlooms(on root: SCNNode) {
        if root.childNode(withName: "htJCABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCABlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softChampionBannerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJCAStems(on root: SCNNode) {
        if root.childNode(withName: "htJCAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCAStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softChampionBannerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJCALeaves(on root: SCNNode) {
        if root.childNode(withName: "htJCALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCALeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softChampionBannerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJCABees(on root: SCNNode) {
        if root.childNode(withName: "htJCABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCABees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softChampionBannerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJCADew(on root: SCNNode) {
        if root.childNode(withName: "htJCADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCADew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softChampionBannerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJCAGrass(on root: SCNNode) {
        if root.childNode(withName: "htJCAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCAGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softChampionBannerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJCAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJCAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCAButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softChampionBannerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJCAStone(on root: SCNNode) {
        if root.childNode(withName: "htJCAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCAStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softChampionBannerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJCASoil(on root: SCNNode) {
        if root.childNode(withName: "htJCASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCASoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softChampionBannerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJCACloth(on root: SCNNode) {
        if root.childNode(withName: "htJCACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCACloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softChampionBannerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJCABase(on root: SCNNode) {
        if root.childNode(withName: "htJCABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCABase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softChampionBannerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJCAShadow(on root: SCNNode) {
        if root.childNode(withName: "htJCAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCAShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softChampionBannerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChampionBannerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
