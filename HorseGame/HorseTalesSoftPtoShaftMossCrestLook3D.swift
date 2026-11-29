import SceneKit
import UIKit

/// Soft HT SoftPtoShaftMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPtoShaftMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCBWBlooms(on: root)
        addCBWStems(on: root)
        addCBWLeaves(on: root)
        addCBWBees(on: root)
        addCBWDew(on: root)
        addCBWGrass(on: root)
        addCBWButterfly(on: root)
        addCBWStone(on: root)
        addCBWSoil(on: root)
        addCBWCloth(on: root)
        addCBWBase(on: root)
        addCBWShadow(on: root)
        polishSoftPtoShaftMossCrestMaterials(on: root)
    }

    private static func addCBWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCBWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBWBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softPtoShaftMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCBWStems(on root: SCNNode) {
        if root.childNode(withName: "htCBWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBWStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softPtoShaftMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCBWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCBWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBWLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softPtoShaftMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCBWBees(on root: SCNNode) {
        if root.childNode(withName: "htCBWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBWBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softPtoShaftMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCBWDew(on root: SCNNode) {
        if root.childNode(withName: "htCBWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBWDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softPtoShaftMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCBWGrass(on root: SCNNode) {
        if root.childNode(withName: "htCBWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBWGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softPtoShaftMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCBWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCBWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBWButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softPtoShaftMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCBWStone(on root: SCNNode) {
        if root.childNode(withName: "htCBWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBWStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softPtoShaftMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCBWSoil(on root: SCNNode) {
        if root.childNode(withName: "htCBWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBWSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPtoShaftMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCBWCloth(on root: SCNNode) {
        if root.childNode(withName: "htCBWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBWCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPtoShaftMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCBWBase(on root: SCNNode) {
        if root.childNode(withName: "htCBWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBWBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPtoShaftMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCBWShadow(on root: SCNNode) {
        if root.childNode(withName: "htCBWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBWShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPtoShaftMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPtoShaftMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
