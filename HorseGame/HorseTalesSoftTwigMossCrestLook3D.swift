import SceneKit
import UIKit

/// Soft HT SoftTwigMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTwigMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTwjBlooms(on: root)
        addTwjStems(on: root)
        addTwjLeaves(on: root)
        addTwjBees(on: root)
        addTwjDew(on: root)
        addTwjGrass(on: root)
        addTwjButterfly(on: root)
        addTwjStone(on: root)
        addTwjSoil(on: root)
        addTwjCloth(on: root)
        addTwjBase(on: root)
        addTwjShadow(on: root)
        polishSoftTwigMossCrestMaterials(on: root)
    }

    private static func addTwjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTwjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTwjBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softTwigMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTwjStems(on root: SCNNode) {
        if root.childNode(withName: "htTwjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTwjStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softTwigMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTwjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTwjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTwjLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softTwigMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTwjBees(on root: SCNNode) {
        if root.childNode(withName: "htTwjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTwjBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softTwigMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTwjDew(on root: SCNNode) {
        if root.childNode(withName: "htTwjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTwjDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softTwigMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTwjGrass(on root: SCNNode) {
        if root.childNode(withName: "htTwjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTwjGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softTwigMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTwjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTwjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTwjButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softTwigMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTwjStone(on root: SCNNode) {
        if root.childNode(withName: "htTwjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTwjStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softTwigMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTwjSoil(on root: SCNNode) {
        if root.childNode(withName: "htTwjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTwjSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTwigMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTwjCloth(on root: SCNNode) {
        if root.childNode(withName: "htTwjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTwjCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTwigMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTwjBase(on root: SCNNode) {
        if root.childNode(withName: "htTwjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTwjBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTwigMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTwjShadow(on root: SCNNode) {
        if root.childNode(withName: "htTwjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTwjShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTwigMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTwigMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
