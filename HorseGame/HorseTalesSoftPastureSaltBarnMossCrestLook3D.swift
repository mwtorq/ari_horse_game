import SceneKit
import UIKit

/// Soft HT SoftPastureSaltBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPastureSaltBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGZQBlooms(on: root)
        addGZQStems(on: root)
        addGZQLeaves(on: root)
        addGZQBees(on: root)
        addGZQDew(on: root)
        addGZQGrass(on: root)
        addGZQButterfly(on: root)
        addGZQStone(on: root)
        addGZQSoil(on: root)
        addGZQCloth(on: root)
        addGZQBase(on: root)
        addGZQShadow(on: root)
        polishSoftPastureSaltBarnMossCrestMaterials(on: root)
    }

    private static func addGZQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGZQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZQBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softPastureSaltBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGZQStems(on root: SCNNode) {
        if root.childNode(withName: "htGZQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZQStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softPastureSaltBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGZQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGZQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZQLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softPastureSaltBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGZQBees(on root: SCNNode) {
        if root.childNode(withName: "htGZQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZQBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softPastureSaltBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGZQDew(on root: SCNNode) {
        if root.childNode(withName: "htGZQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZQDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softPastureSaltBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGZQGrass(on root: SCNNode) {
        if root.childNode(withName: "htGZQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZQGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softPastureSaltBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGZQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGZQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZQButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softPastureSaltBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGZQStone(on root: SCNNode) {
        if root.childNode(withName: "htGZQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZQStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softPastureSaltBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGZQSoil(on root: SCNNode) {
        if root.childNode(withName: "htGZQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZQSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPastureSaltBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGZQCloth(on root: SCNNode) {
        if root.childNode(withName: "htGZQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZQCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPastureSaltBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGZQBase(on root: SCNNode) {
        if root.childNode(withName: "htGZQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZQBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPastureSaltBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGZQShadow(on root: SCNNode) {
        if root.childNode(withName: "htGZQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZQShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPastureSaltBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPastureSaltBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
