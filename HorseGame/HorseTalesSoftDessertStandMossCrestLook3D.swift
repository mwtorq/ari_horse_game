import SceneKit
import UIKit

/// Soft HT SoftDessertStandMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDessertStandMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDWWBlooms(on: root)
        addDWWStems(on: root)
        addDWWLeaves(on: root)
        addDWWBees(on: root)
        addDWWDew(on: root)
        addDWWGrass(on: root)
        addDWWButterfly(on: root)
        addDWWStone(on: root)
        addDWWSoil(on: root)
        addDWWCloth(on: root)
        addDWWBase(on: root)
        addDWWShadow(on: root)
        polishSoftDessertStandMossCrestMaterials(on: root)
    }

    private static func addDWWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDWWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWWBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softDessertStandMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDWWStems(on root: SCNNode) {
        if root.childNode(withName: "htDWWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWWStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softDessertStandMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDWWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDWWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWWLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softDessertStandMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDWWBees(on root: SCNNode) {
        if root.childNode(withName: "htDWWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWWBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softDessertStandMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDWWDew(on root: SCNNode) {
        if root.childNode(withName: "htDWWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWWDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softDessertStandMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDWWGrass(on root: SCNNode) {
        if root.childNode(withName: "htDWWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWWGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softDessertStandMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDWWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDWWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWWButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softDessertStandMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDWWStone(on root: SCNNode) {
        if root.childNode(withName: "htDWWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWWStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softDessertStandMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDWWSoil(on root: SCNNode) {
        if root.childNode(withName: "htDWWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWWSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDessertStandMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDWWCloth(on root: SCNNode) {
        if root.childNode(withName: "htDWWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWWCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDessertStandMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDWWBase(on root: SCNNode) {
        if root.childNode(withName: "htDWWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWWBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDessertStandMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDWWShadow(on root: SCNNode) {
        if root.childNode(withName: "htDWWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWWShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDessertStandMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDessertStandMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
