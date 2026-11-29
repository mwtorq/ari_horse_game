import SceneKit
import UIKit

/// Soft HT SoftNighthawkNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNighthawkNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBKQBlooms(on: root)
        addBKQStems(on: root)
        addBKQLeaves(on: root)
        addBKQBees(on: root)
        addBKQDew(on: root)
        addBKQGrass(on: root)
        addBKQButterfly(on: root)
        addBKQStone(on: root)
        addBKQSoil(on: root)
        addBKQCloth(on: root)
        addBKQBase(on: root)
        addBKQShadow(on: root)
        polishSoftNighthawkNestMossCrestMaterials(on: root)
    }

    private static func addBKQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBKQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKQBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softNighthawkNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBKQStems(on root: SCNNode) {
        if root.childNode(withName: "htBKQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKQStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softNighthawkNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBKQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBKQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKQLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softNighthawkNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBKQBees(on root: SCNNode) {
        if root.childNode(withName: "htBKQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKQBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softNighthawkNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBKQDew(on root: SCNNode) {
        if root.childNode(withName: "htBKQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKQDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softNighthawkNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBKQGrass(on root: SCNNode) {
        if root.childNode(withName: "htBKQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKQGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softNighthawkNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBKQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBKQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKQButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softNighthawkNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBKQStone(on root: SCNNode) {
        if root.childNode(withName: "htBKQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKQStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softNighthawkNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBKQSoil(on root: SCNNode) {
        if root.childNode(withName: "htBKQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKQSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softNighthawkNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBKQCloth(on root: SCNNode) {
        if root.childNode(withName: "htBKQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKQCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softNighthawkNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBKQBase(on root: SCNNode) {
        if root.childNode(withName: "htBKQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKQBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softNighthawkNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBKQShadow(on root: SCNNode) {
        if root.childNode(withName: "htBKQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKQShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softNighthawkNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNighthawkNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
