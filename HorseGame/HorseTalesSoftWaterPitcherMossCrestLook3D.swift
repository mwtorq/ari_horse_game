import SceneKit
import UIKit

/// Soft HT SoftWaterPitcherMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWaterPitcherMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDVWBlooms(on: root)
        addDVWStems(on: root)
        addDVWLeaves(on: root)
        addDVWBees(on: root)
        addDVWDew(on: root)
        addDVWGrass(on: root)
        addDVWButterfly(on: root)
        addDVWStone(on: root)
        addDVWSoil(on: root)
        addDVWCloth(on: root)
        addDVWBase(on: root)
        addDVWShadow(on: root)
        polishSoftWaterPitcherMossCrestMaterials(on: root)
    }

    private static func addDVWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDVWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVWBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softWaterPitcherMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDVWStems(on root: SCNNode) {
        if root.childNode(withName: "htDVWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVWStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softWaterPitcherMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDVWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDVWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVWLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softWaterPitcherMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDVWBees(on root: SCNNode) {
        if root.childNode(withName: "htDVWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVWBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softWaterPitcherMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDVWDew(on root: SCNNode) {
        if root.childNode(withName: "htDVWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVWDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softWaterPitcherMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDVWGrass(on root: SCNNode) {
        if root.childNode(withName: "htDVWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVWGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softWaterPitcherMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDVWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDVWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVWButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softWaterPitcherMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDVWStone(on root: SCNNode) {
        if root.childNode(withName: "htDVWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVWStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softWaterPitcherMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDVWSoil(on root: SCNNode) {
        if root.childNode(withName: "htDVWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVWSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWaterPitcherMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDVWCloth(on root: SCNNode) {
        if root.childNode(withName: "htDVWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVWCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWaterPitcherMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDVWBase(on root: SCNNode) {
        if root.childNode(withName: "htDVWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVWBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWaterPitcherMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDVWShadow(on root: SCNNode) {
        if root.childNode(withName: "htDVWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVWShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWaterPitcherMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWaterPitcherMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
