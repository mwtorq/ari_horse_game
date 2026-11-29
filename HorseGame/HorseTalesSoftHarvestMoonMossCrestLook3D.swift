import SceneKit
import UIKit

/// Soft HT SoftHarvestMoonMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHarvestMoonMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addUpjBlooms(on: root)
        addUpjStems(on: root)
        addUpjLeaves(on: root)
        addUpjBees(on: root)
        addUpjDew(on: root)
        addUpjGrass(on: root)
        addUpjButterfly(on: root)
        addUpjStone(on: root)
        addUpjSoil(on: root)
        addUpjCloth(on: root)
        addUpjBase(on: root)
        addUpjShadow(on: root)
        polishSoftHarvestMoonMossCrestMaterials(on: root)
    }

    private static func addUpjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htUpjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUpjBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softHarvestMoonMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUpjStems(on root: SCNNode) {
        if root.childNode(withName: "htUpjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUpjStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softHarvestMoonMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUpjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htUpjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUpjLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softHarvestMoonMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addUpjBees(on root: SCNNode) {
        if root.childNode(withName: "htUpjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUpjBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softHarvestMoonMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUpjDew(on root: SCNNode) {
        if root.childNode(withName: "htUpjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUpjDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softHarvestMoonMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addUpjGrass(on root: SCNNode) {
        if root.childNode(withName: "htUpjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUpjGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softHarvestMoonMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addUpjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htUpjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUpjButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softHarvestMoonMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUpjStone(on root: SCNNode) {
        if root.childNode(withName: "htUpjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUpjStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softHarvestMoonMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUpjSoil(on root: SCNNode) {
        if root.childNode(withName: "htUpjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUpjSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHarvestMoonMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUpjCloth(on root: SCNNode) {
        if root.childNode(withName: "htUpjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUpjCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHarvestMoonMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUpjBase(on root: SCNNode) {
        if root.childNode(withName: "htUpjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUpjBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHarvestMoonMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUpjShadow(on root: SCNNode) {
        if root.childNode(withName: "htUpjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUpjShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHarvestMoonMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHarvestMoonMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
