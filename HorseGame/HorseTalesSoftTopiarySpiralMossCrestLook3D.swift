import SceneKit
import UIKit

/// Soft HT SoftTopiarySpiralMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTopiarySpiralMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAOWBlooms(on: root)
        addAOWStems(on: root)
        addAOWLeaves(on: root)
        addAOWBees(on: root)
        addAOWDew(on: root)
        addAOWGrass(on: root)
        addAOWButterfly(on: root)
        addAOWStone(on: root)
        addAOWSoil(on: root)
        addAOWCloth(on: root)
        addAOWBase(on: root)
        addAOWShadow(on: root)
        polishSoftTopiarySpiralMossCrestMaterials(on: root)
    }

    private static func addAOWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAOWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOWBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softTopiarySpiralMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAOWStems(on root: SCNNode) {
        if root.childNode(withName: "htAOWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOWStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softTopiarySpiralMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAOWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAOWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOWLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softTopiarySpiralMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAOWBees(on root: SCNNode) {
        if root.childNode(withName: "htAOWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOWBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softTopiarySpiralMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAOWDew(on root: SCNNode) {
        if root.childNode(withName: "htAOWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOWDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softTopiarySpiralMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAOWGrass(on root: SCNNode) {
        if root.childNode(withName: "htAOWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOWGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softTopiarySpiralMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAOWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAOWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOWButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softTopiarySpiralMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAOWStone(on root: SCNNode) {
        if root.childNode(withName: "htAOWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOWStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softTopiarySpiralMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAOWSoil(on root: SCNNode) {
        if root.childNode(withName: "htAOWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOWSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTopiarySpiralMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAOWCloth(on root: SCNNode) {
        if root.childNode(withName: "htAOWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOWCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTopiarySpiralMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAOWBase(on root: SCNNode) {
        if root.childNode(withName: "htAOWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOWBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTopiarySpiralMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAOWShadow(on root: SCNNode) {
        if root.childNode(withName: "htAOWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOWShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTopiarySpiralMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTopiarySpiralMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
