import SceneKit
import UIKit

/// Soft HT SoftChampionWashBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChampionWashBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJBWBlooms(on: root)
        addJBWStems(on: root)
        addJBWLeaves(on: root)
        addJBWBees(on: root)
        addJBWDew(on: root)
        addJBWGrass(on: root)
        addJBWButterfly(on: root)
        addJBWStone(on: root)
        addJBWSoil(on: root)
        addJBWCloth(on: root)
        addJBWBase(on: root)
        addJBWShadow(on: root)
        polishSoftChampionWashBarnMossCrestMaterials(on: root)
    }

    private static func addJBWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJBWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBWBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softChampionWashBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJBWStems(on root: SCNNode) {
        if root.childNode(withName: "htJBWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBWStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softChampionWashBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJBWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJBWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBWLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softChampionWashBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJBWBees(on root: SCNNode) {
        if root.childNode(withName: "htJBWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBWBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softChampionWashBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJBWDew(on root: SCNNode) {
        if root.childNode(withName: "htJBWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBWDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softChampionWashBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJBWGrass(on root: SCNNode) {
        if root.childNode(withName: "htJBWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBWGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softChampionWashBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJBWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJBWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBWButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softChampionWashBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJBWStone(on root: SCNNode) {
        if root.childNode(withName: "htJBWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBWStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softChampionWashBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJBWSoil(on root: SCNNode) {
        if root.childNode(withName: "htJBWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBWSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChampionWashBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJBWCloth(on root: SCNNode) {
        if root.childNode(withName: "htJBWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBWCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChampionWashBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJBWBase(on root: SCNNode) {
        if root.childNode(withName: "htJBWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBWBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChampionWashBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJBWShadow(on root: SCNNode) {
        if root.childNode(withName: "htJBWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBWShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChampionWashBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChampionWashBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
