import SceneKit
import UIKit

/// Soft HT SoftRiceBranHoofMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRiceBranHoofMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFEWBlooms(on: root)
        addFEWStems(on: root)
        addFEWLeaves(on: root)
        addFEWBees(on: root)
        addFEWDew(on: root)
        addFEWGrass(on: root)
        addFEWButterfly(on: root)
        addFEWStone(on: root)
        addFEWSoil(on: root)
        addFEWCloth(on: root)
        addFEWBase(on: root)
        addFEWShadow(on: root)
        polishSoftRiceBranHoofMossCrestMaterials(on: root)
    }

    private static func addFEWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFEWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEWBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softRiceBranHoofMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFEWStems(on root: SCNNode) {
        if root.childNode(withName: "htFEWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEWStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softRiceBranHoofMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFEWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFEWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEWLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softRiceBranHoofMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFEWBees(on root: SCNNode) {
        if root.childNode(withName: "htFEWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEWBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softRiceBranHoofMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFEWDew(on root: SCNNode) {
        if root.childNode(withName: "htFEWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEWDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softRiceBranHoofMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFEWGrass(on root: SCNNode) {
        if root.childNode(withName: "htFEWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEWGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softRiceBranHoofMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFEWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFEWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEWButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softRiceBranHoofMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFEWStone(on root: SCNNode) {
        if root.childNode(withName: "htFEWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEWStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softRiceBranHoofMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFEWSoil(on root: SCNNode) {
        if root.childNode(withName: "htFEWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEWSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRiceBranHoofMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFEWCloth(on root: SCNNode) {
        if root.childNode(withName: "htFEWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEWCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRiceBranHoofMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFEWBase(on root: SCNNode) {
        if root.childNode(withName: "htFEWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEWBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRiceBranHoofMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFEWShadow(on root: SCNNode) {
        if root.childNode(withName: "htFEWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFEWShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRiceBranHoofMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRiceBranHoofMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
