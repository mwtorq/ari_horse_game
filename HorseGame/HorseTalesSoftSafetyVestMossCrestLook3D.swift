import SceneKit
import UIKit

/// Soft HT SoftSafetyVestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSafetyVestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBEWBlooms(on: root)
        addBEWStems(on: root)
        addBEWLeaves(on: root)
        addBEWBees(on: root)
        addBEWDew(on: root)
        addBEWGrass(on: root)
        addBEWButterfly(on: root)
        addBEWStone(on: root)
        addBEWSoil(on: root)
        addBEWCloth(on: root)
        addBEWBase(on: root)
        addBEWShadow(on: root)
        polishSoftSafetyVestMossCrestMaterials(on: root)
    }

    private static func addBEWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBEWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEWBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSafetyVestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBEWStems(on root: SCNNode) {
        if root.childNode(withName: "htBEWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEWStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSafetyVestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBEWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBEWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEWLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSafetyVestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBEWBees(on root: SCNNode) {
        if root.childNode(withName: "htBEWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEWBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSafetyVestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBEWDew(on root: SCNNode) {
        if root.childNode(withName: "htBEWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEWDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSafetyVestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBEWGrass(on root: SCNNode) {
        if root.childNode(withName: "htBEWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEWGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSafetyVestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBEWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBEWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEWButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSafetyVestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBEWStone(on root: SCNNode) {
        if root.childNode(withName: "htBEWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEWStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSafetyVestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBEWSoil(on root: SCNNode) {
        if root.childNode(withName: "htBEWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEWSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSafetyVestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBEWCloth(on root: SCNNode) {
        if root.childNode(withName: "htBEWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEWCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSafetyVestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBEWBase(on root: SCNNode) {
        if root.childNode(withName: "htBEWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEWBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSafetyVestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBEWShadow(on root: SCNNode) {
        if root.childNode(withName: "htBEWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEWShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSafetyVestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSafetyVestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
