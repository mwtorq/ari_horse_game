import SceneKit
import UIKit

/// Soft HT SoftWaterYokeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWaterYokeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGWWBlooms(on: root)
        addGWWStems(on: root)
        addGWWLeaves(on: root)
        addGWWBees(on: root)
        addGWWDew(on: root)
        addGWWGrass(on: root)
        addGWWButterfly(on: root)
        addGWWStone(on: root)
        addGWWSoil(on: root)
        addGWWCloth(on: root)
        addGWWBase(on: root)
        addGWWShadow(on: root)
        polishSoftWaterYokeBarnMossCrestMaterials(on: root)
    }

    private static func addGWWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGWWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWWBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softWaterYokeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGWWStems(on root: SCNNode) {
        if root.childNode(withName: "htGWWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWWStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softWaterYokeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGWWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGWWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWWLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softWaterYokeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGWWBees(on root: SCNNode) {
        if root.childNode(withName: "htGWWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWWBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softWaterYokeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGWWDew(on root: SCNNode) {
        if root.childNode(withName: "htGWWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWWDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softWaterYokeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGWWGrass(on root: SCNNode) {
        if root.childNode(withName: "htGWWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWWGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softWaterYokeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGWWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGWWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWWButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softWaterYokeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGWWStone(on root: SCNNode) {
        if root.childNode(withName: "htGWWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWWStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softWaterYokeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGWWSoil(on root: SCNNode) {
        if root.childNode(withName: "htGWWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWWSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWaterYokeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGWWCloth(on root: SCNNode) {
        if root.childNode(withName: "htGWWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWWCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWaterYokeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGWWBase(on root: SCNNode) {
        if root.childNode(withName: "htGWWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWWBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWaterYokeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGWWShadow(on root: SCNNode) {
        if root.childNode(withName: "htGWWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWWShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWaterYokeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWaterYokeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
