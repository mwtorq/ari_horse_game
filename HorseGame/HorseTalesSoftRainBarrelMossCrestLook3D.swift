import SceneKit
import UIKit

/// Soft HT SoftRainBarrelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRainBarrelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSxjBlooms(on: root)
        addSxjStems(on: root)
        addSxjLeaves(on: root)
        addSxjBees(on: root)
        addSxjDew(on: root)
        addSxjGrass(on: root)
        addSxjButterfly(on: root)
        addSxjStone(on: root)
        addSxjSoil(on: root)
        addSxjCloth(on: root)
        addSxjBase(on: root)
        addSxjShadow(on: root)
        polishSoftRainBarrelMossCrestMaterials(on: root)
    }

    private static func addSxjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSxjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSxjBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softRainBarrelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSxjStems(on root: SCNNode) {
        if root.childNode(withName: "htSxjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSxjStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softRainBarrelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSxjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSxjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSxjLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softRainBarrelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSxjBees(on root: SCNNode) {
        if root.childNode(withName: "htSxjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSxjBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softRainBarrelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSxjDew(on root: SCNNode) {
        if root.childNode(withName: "htSxjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSxjDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softRainBarrelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSxjGrass(on root: SCNNode) {
        if root.childNode(withName: "htSxjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSxjGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softRainBarrelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSxjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSxjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSxjButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softRainBarrelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSxjStone(on root: SCNNode) {
        if root.childNode(withName: "htSxjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSxjStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softRainBarrelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSxjSoil(on root: SCNNode) {
        if root.childNode(withName: "htSxjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSxjSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRainBarrelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSxjCloth(on root: SCNNode) {
        if root.childNode(withName: "htSxjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSxjCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRainBarrelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSxjBase(on root: SCNNode) {
        if root.childNode(withName: "htSxjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSxjBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRainBarrelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSxjShadow(on root: SCNNode) {
        if root.childNode(withName: "htSxjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSxjShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRainBarrelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRainBarrelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
