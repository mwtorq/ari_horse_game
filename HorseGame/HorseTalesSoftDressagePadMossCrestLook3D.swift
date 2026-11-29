import SceneKit
import UIKit

/// Soft HT SoftDressagePadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDressagePadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBCWBlooms(on: root)
        addBCWStems(on: root)
        addBCWLeaves(on: root)
        addBCWBees(on: root)
        addBCWDew(on: root)
        addBCWGrass(on: root)
        addBCWButterfly(on: root)
        addBCWStone(on: root)
        addBCWSoil(on: root)
        addBCWCloth(on: root)
        addBCWBase(on: root)
        addBCWShadow(on: root)
        polishSoftDressagePadMossCrestMaterials(on: root)
    }

    private static func addBCWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBCWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCWBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softDressagePadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBCWStems(on root: SCNNode) {
        if root.childNode(withName: "htBCWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCWStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softDressagePadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBCWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBCWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCWLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softDressagePadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBCWBees(on root: SCNNode) {
        if root.childNode(withName: "htBCWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCWBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softDressagePadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBCWDew(on root: SCNNode) {
        if root.childNode(withName: "htBCWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCWDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softDressagePadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBCWGrass(on root: SCNNode) {
        if root.childNode(withName: "htBCWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCWGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softDressagePadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBCWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBCWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCWButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softDressagePadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBCWStone(on root: SCNNode) {
        if root.childNode(withName: "htBCWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCWStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softDressagePadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBCWSoil(on root: SCNNode) {
        if root.childNode(withName: "htBCWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCWSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDressagePadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBCWCloth(on root: SCNNode) {
        if root.childNode(withName: "htBCWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCWCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDressagePadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBCWBase(on root: SCNNode) {
        if root.childNode(withName: "htBCWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCWBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDressagePadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBCWShadow(on root: SCNNode) {
        if root.childNode(withName: "htBCWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCWShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDressagePadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDressagePadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
