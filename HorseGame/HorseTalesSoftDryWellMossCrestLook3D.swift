import SceneKit
import UIKit

/// Soft HT SoftDryWellMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDryWellMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDNWBlooms(on: root)
        addDNWStems(on: root)
        addDNWLeaves(on: root)
        addDNWBees(on: root)
        addDNWDew(on: root)
        addDNWGrass(on: root)
        addDNWButterfly(on: root)
        addDNWStone(on: root)
        addDNWSoil(on: root)
        addDNWCloth(on: root)
        addDNWBase(on: root)
        addDNWShadow(on: root)
        polishSoftDryWellMossCrestMaterials(on: root)
    }

    private static func addDNWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDNWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNWBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softDryWellMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDNWStems(on root: SCNNode) {
        if root.childNode(withName: "htDNWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNWStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softDryWellMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDNWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDNWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNWLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softDryWellMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDNWBees(on root: SCNNode) {
        if root.childNode(withName: "htDNWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNWBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softDryWellMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDNWDew(on root: SCNNode) {
        if root.childNode(withName: "htDNWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNWDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softDryWellMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDNWGrass(on root: SCNNode) {
        if root.childNode(withName: "htDNWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNWGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softDryWellMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDNWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDNWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNWButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softDryWellMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDNWStone(on root: SCNNode) {
        if root.childNode(withName: "htDNWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNWStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softDryWellMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDNWSoil(on root: SCNNode) {
        if root.childNode(withName: "htDNWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNWSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDryWellMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDNWCloth(on root: SCNNode) {
        if root.childNode(withName: "htDNWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNWCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDryWellMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDNWBase(on root: SCNNode) {
        if root.childNode(withName: "htDNWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNWBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDryWellMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDNWShadow(on root: SCNNode) {
        if root.childNode(withName: "htDNWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNWShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDryWellMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDryWellMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
