import SceneKit
import UIKit

/// Soft HT SoftWashRackApronMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWashRackApronMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHFWBlooms(on: root)
        addHFWStems(on: root)
        addHFWLeaves(on: root)
        addHFWBees(on: root)
        addHFWDew(on: root)
        addHFWGrass(on: root)
        addHFWButterfly(on: root)
        addHFWStone(on: root)
        addHFWSoil(on: root)
        addHFWCloth(on: root)
        addHFWBase(on: root)
        addHFWShadow(on: root)
        polishSoftWashRackApronMossCrestMaterials(on: root)
    }

    private static func addHFWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHFWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFWBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softWashRackApronMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHFWStems(on root: SCNNode) {
        if root.childNode(withName: "htHFWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFWStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softWashRackApronMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHFWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHFWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFWLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softWashRackApronMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHFWBees(on root: SCNNode) {
        if root.childNode(withName: "htHFWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFWBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softWashRackApronMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHFWDew(on root: SCNNode) {
        if root.childNode(withName: "htHFWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFWDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softWashRackApronMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHFWGrass(on root: SCNNode) {
        if root.childNode(withName: "htHFWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFWGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softWashRackApronMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHFWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHFWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFWButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softWashRackApronMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHFWStone(on root: SCNNode) {
        if root.childNode(withName: "htHFWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFWStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softWashRackApronMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHFWSoil(on root: SCNNode) {
        if root.childNode(withName: "htHFWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFWSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWashRackApronMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHFWCloth(on root: SCNNode) {
        if root.childNode(withName: "htHFWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFWCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWashRackApronMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHFWBase(on root: SCNNode) {
        if root.childNode(withName: "htHFWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFWBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWashRackApronMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHFWShadow(on root: SCNNode) {
        if root.childNode(withName: "htHFWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFWShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWashRackApronMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWashRackApronMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
