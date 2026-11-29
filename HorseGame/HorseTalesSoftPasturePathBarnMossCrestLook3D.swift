import SceneKit
import UIKit

/// Soft HT SoftPasturePathBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPasturePathBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGZWBlooms(on: root)
        addGZWStems(on: root)
        addGZWLeaves(on: root)
        addGZWBees(on: root)
        addGZWDew(on: root)
        addGZWGrass(on: root)
        addGZWButterfly(on: root)
        addGZWStone(on: root)
        addGZWSoil(on: root)
        addGZWCloth(on: root)
        addGZWBase(on: root)
        addGZWShadow(on: root)
        polishSoftPasturePathBarnMossCrestMaterials(on: root)
    }

    private static func addGZWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGZWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZWBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softPasturePathBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGZWStems(on root: SCNNode) {
        if root.childNode(withName: "htGZWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZWStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softPasturePathBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGZWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGZWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZWLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softPasturePathBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGZWBees(on root: SCNNode) {
        if root.childNode(withName: "htGZWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZWBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softPasturePathBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGZWDew(on root: SCNNode) {
        if root.childNode(withName: "htGZWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZWDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softPasturePathBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGZWGrass(on root: SCNNode) {
        if root.childNode(withName: "htGZWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZWGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softPasturePathBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGZWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGZWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZWButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softPasturePathBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGZWStone(on root: SCNNode) {
        if root.childNode(withName: "htGZWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZWStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softPasturePathBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGZWSoil(on root: SCNNode) {
        if root.childNode(withName: "htGZWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZWSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPasturePathBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGZWCloth(on root: SCNNode) {
        if root.childNode(withName: "htGZWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZWCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPasturePathBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGZWBase(on root: SCNNode) {
        if root.childNode(withName: "htGZWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZWBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPasturePathBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGZWShadow(on root: SCNNode) {
        if root.childNode(withName: "htGZWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZWShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPasturePathBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPasturePathBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
