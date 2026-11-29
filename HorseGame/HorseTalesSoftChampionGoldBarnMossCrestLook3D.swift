import SceneKit
import UIKit

/// Soft HT SoftChampionGoldBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChampionGoldBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJBCBlooms(on: root)
        addJBCStems(on: root)
        addJBCLeaves(on: root)
        addJBCBees(on: root)
        addJBCDew(on: root)
        addJBCGrass(on: root)
        addJBCButterfly(on: root)
        addJBCStone(on: root)
        addJBCSoil(on: root)
        addJBCCloth(on: root)
        addJBCBase(on: root)
        addJBCShadow(on: root)
        polishSoftChampionGoldBarnMossCrestMaterials(on: root)
    }

    private static func addJBCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJBCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBCBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softChampionGoldBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJBCStems(on root: SCNNode) {
        if root.childNode(withName: "htJBCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBCStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softChampionGoldBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJBCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJBCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBCLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softChampionGoldBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJBCBees(on root: SCNNode) {
        if root.childNode(withName: "htJBCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBCBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softChampionGoldBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJBCDew(on root: SCNNode) {
        if root.childNode(withName: "htJBCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBCDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softChampionGoldBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJBCGrass(on root: SCNNode) {
        if root.childNode(withName: "htJBCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBCGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softChampionGoldBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJBCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJBCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBCButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softChampionGoldBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJBCStone(on root: SCNNode) {
        if root.childNode(withName: "htJBCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBCStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softChampionGoldBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJBCSoil(on root: SCNNode) {
        if root.childNode(withName: "htJBCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBCSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChampionGoldBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJBCCloth(on root: SCNNode) {
        if root.childNode(withName: "htJBCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBCCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChampionGoldBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJBCBase(on root: SCNNode) {
        if root.childNode(withName: "htJBCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBCBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChampionGoldBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJBCShadow(on root: SCNNode) {
        if root.childNode(withName: "htJBCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBCShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChampionGoldBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChampionGoldBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
