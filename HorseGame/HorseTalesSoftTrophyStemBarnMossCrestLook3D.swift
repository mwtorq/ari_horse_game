import SceneKit
import UIKit

/// Soft HT SoftTrophyStemBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrophyStemBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIPXBlooms(on: root)
        addIPXStems(on: root)
        addIPXLeaves(on: root)
        addIPXBees(on: root)
        addIPXDew(on: root)
        addIPXGrass(on: root)
        addIPXButterfly(on: root)
        addIPXStone(on: root)
        addIPXSoil(on: root)
        addIPXCloth(on: root)
        addIPXBase(on: root)
        addIPXShadow(on: root)
        polishSoftTrophyStemBarnMossCrestMaterials(on: root)
    }

    private static func addIPXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIPXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPXBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrophyStemBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIPXStems(on root: SCNNode) {
        if root.childNode(withName: "htIPXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPXStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrophyStemBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIPXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIPXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPXLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrophyStemBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIPXBees(on root: SCNNode) {
        if root.childNode(withName: "htIPXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPXBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrophyStemBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIPXDew(on root: SCNNode) {
        if root.childNode(withName: "htIPXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPXDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrophyStemBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIPXGrass(on root: SCNNode) {
        if root.childNode(withName: "htIPXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPXGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrophyStemBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIPXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIPXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPXButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrophyStemBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIPXStone(on root: SCNNode) {
        if root.childNode(withName: "htIPXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPXStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrophyStemBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIPXSoil(on root: SCNNode) {
        if root.childNode(withName: "htIPXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPXSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTrophyStemBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIPXCloth(on root: SCNNode) {
        if root.childNode(withName: "htIPXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPXCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTrophyStemBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIPXBase(on root: SCNNode) {
        if root.childNode(withName: "htIPXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPXBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTrophyStemBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIPXShadow(on root: SCNNode) {
        if root.childNode(withName: "htIPXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPXShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTrophyStemBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrophyStemBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
