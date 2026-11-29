import SceneKit
import UIKit

/// Soft HT SoftPairReinMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPairReinMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBVWBlooms(on: root)
        addBVWStems(on: root)
        addBVWLeaves(on: root)
        addBVWBees(on: root)
        addBVWDew(on: root)
        addBVWGrass(on: root)
        addBVWButterfly(on: root)
        addBVWStone(on: root)
        addBVWSoil(on: root)
        addBVWCloth(on: root)
        addBVWBase(on: root)
        addBVWShadow(on: root)
        polishSoftPairReinMossCrestMaterials(on: root)
    }

    private static func addBVWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBVWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVWBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softPairReinMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBVWStems(on root: SCNNode) {
        if root.childNode(withName: "htBVWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVWStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softPairReinMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBVWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBVWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVWLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softPairReinMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBVWBees(on root: SCNNode) {
        if root.childNode(withName: "htBVWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVWBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softPairReinMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBVWDew(on root: SCNNode) {
        if root.childNode(withName: "htBVWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVWDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softPairReinMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBVWGrass(on root: SCNNode) {
        if root.childNode(withName: "htBVWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVWGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softPairReinMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBVWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBVWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVWButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softPairReinMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBVWStone(on root: SCNNode) {
        if root.childNode(withName: "htBVWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVWStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softPairReinMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBVWSoil(on root: SCNNode) {
        if root.childNode(withName: "htBVWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVWSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPairReinMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBVWCloth(on root: SCNNode) {
        if root.childNode(withName: "htBVWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVWCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPairReinMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBVWBase(on root: SCNNode) {
        if root.childNode(withName: "htBVWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVWBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPairReinMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBVWShadow(on root: SCNNode) {
        if root.childNode(withName: "htBVWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVWShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPairReinMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPairReinMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
