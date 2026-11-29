import SceneKit
import UIKit

/// Soft HT SoftMurreNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMurreNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBLWBlooms(on: root)
        addBLWStems(on: root)
        addBLWLeaves(on: root)
        addBLWBees(on: root)
        addBLWDew(on: root)
        addBLWGrass(on: root)
        addBLWButterfly(on: root)
        addBLWStone(on: root)
        addBLWSoil(on: root)
        addBLWCloth(on: root)
        addBLWBase(on: root)
        addBLWShadow(on: root)
        polishSoftMurreNestMossCrestMaterials(on: root)
    }

    private static func addBLWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBLWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLWBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softMurreNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBLWStems(on root: SCNNode) {
        if root.childNode(withName: "htBLWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLWStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softMurreNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBLWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBLWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLWLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softMurreNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBLWBees(on root: SCNNode) {
        if root.childNode(withName: "htBLWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLWBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softMurreNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBLWDew(on root: SCNNode) {
        if root.childNode(withName: "htBLWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLWDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softMurreNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBLWGrass(on root: SCNNode) {
        if root.childNode(withName: "htBLWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLWGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softMurreNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBLWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBLWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLWButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softMurreNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBLWStone(on root: SCNNode) {
        if root.childNode(withName: "htBLWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLWStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softMurreNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBLWSoil(on root: SCNNode) {
        if root.childNode(withName: "htBLWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLWSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMurreNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBLWCloth(on root: SCNNode) {
        if root.childNode(withName: "htBLWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLWCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMurreNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBLWBase(on root: SCNNode) {
        if root.childNode(withName: "htBLWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLWBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMurreNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBLWShadow(on root: SCNNode) {
        if root.childNode(withName: "htBLWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLWShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMurreNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMurreNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
