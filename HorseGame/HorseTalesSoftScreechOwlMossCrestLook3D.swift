import SceneKit
import UIKit

/// Soft HT SoftScreechOwlMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScreechOwlMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBKHBlooms(on: root)
        addBKHStems(on: root)
        addBKHLeaves(on: root)
        addBKHBees(on: root)
        addBKHDew(on: root)
        addBKHGrass(on: root)
        addBKHButterfly(on: root)
        addBKHStone(on: root)
        addBKHSoil(on: root)
        addBKHCloth(on: root)
        addBKHBase(on: root)
        addBKHShadow(on: root)
        polishSoftScreechOwlMossCrestMaterials(on: root)
    }

    private static func addBKHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBKHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKHBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softScreechOwlMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBKHStems(on root: SCNNode) {
        if root.childNode(withName: "htBKHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKHStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softScreechOwlMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBKHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBKHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKHLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softScreechOwlMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBKHBees(on root: SCNNode) {
        if root.childNode(withName: "htBKHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKHBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softScreechOwlMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBKHDew(on root: SCNNode) {
        if root.childNode(withName: "htBKHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKHDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softScreechOwlMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBKHGrass(on root: SCNNode) {
        if root.childNode(withName: "htBKHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKHGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softScreechOwlMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBKHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBKHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKHButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softScreechOwlMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBKHStone(on root: SCNNode) {
        if root.childNode(withName: "htBKHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKHStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softScreechOwlMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBKHSoil(on root: SCNNode) {
        if root.childNode(withName: "htBKHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKHSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softScreechOwlMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBKHCloth(on root: SCNNode) {
        if root.childNode(withName: "htBKHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKHCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softScreechOwlMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBKHBase(on root: SCNNode) {
        if root.childNode(withName: "htBKHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKHBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softScreechOwlMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBKHShadow(on root: SCNNode) {
        if root.childNode(withName: "htBKHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKHShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softScreechOwlMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScreechOwlMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
