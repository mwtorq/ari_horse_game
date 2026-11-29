import SceneKit
import UIKit

/// Soft HT SoftStarGoldBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStarGoldBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJPWBlooms(on: root)
        addJPWStems(on: root)
        addJPWLeaves(on: root)
        addJPWBees(on: root)
        addJPWDew(on: root)
        addJPWGrass(on: root)
        addJPWButterfly(on: root)
        addJPWStone(on: root)
        addJPWSoil(on: root)
        addJPWCloth(on: root)
        addJPWBase(on: root)
        addJPWShadow(on: root)
        polishSoftStarGoldBarnMossCrestMaterials(on: root)
    }

    private static func addJPWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJPWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPWBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softStarGoldBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJPWStems(on root: SCNNode) {
        if root.childNode(withName: "htJPWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPWStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softStarGoldBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJPWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJPWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPWLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softStarGoldBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJPWBees(on root: SCNNode) {
        if root.childNode(withName: "htJPWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPWBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softStarGoldBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJPWDew(on root: SCNNode) {
        if root.childNode(withName: "htJPWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPWDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softStarGoldBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJPWGrass(on root: SCNNode) {
        if root.childNode(withName: "htJPWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPWGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softStarGoldBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJPWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJPWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPWButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softStarGoldBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJPWStone(on root: SCNNode) {
        if root.childNode(withName: "htJPWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPWStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softStarGoldBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJPWSoil(on root: SCNNode) {
        if root.childNode(withName: "htJPWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPWSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStarGoldBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJPWCloth(on root: SCNNode) {
        if root.childNode(withName: "htJPWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPWCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStarGoldBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJPWBase(on root: SCNNode) {
        if root.childNode(withName: "htJPWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPWBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStarGoldBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJPWShadow(on root: SCNNode) {
        if root.childNode(withName: "htJPWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPWShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStarGoldBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStarGoldBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
