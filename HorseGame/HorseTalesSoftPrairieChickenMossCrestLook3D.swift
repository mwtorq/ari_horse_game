import SceneKit
import UIKit

/// Soft HT SoftPrairieChickenMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPrairieChickenMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBNQBlooms(on: root)
        addBNQStems(on: root)
        addBNQLeaves(on: root)
        addBNQBees(on: root)
        addBNQDew(on: root)
        addBNQGrass(on: root)
        addBNQButterfly(on: root)
        addBNQStone(on: root)
        addBNQSoil(on: root)
        addBNQCloth(on: root)
        addBNQBase(on: root)
        addBNQShadow(on: root)
        polishSoftPrairieChickenMossCrestMaterials(on: root)
    }

    private static func addBNQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBNQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNQBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPrairieChickenMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBNQStems(on root: SCNNode) {
        if root.childNode(withName: "htBNQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNQStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPrairieChickenMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBNQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBNQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNQLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPrairieChickenMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBNQBees(on root: SCNNode) {
        if root.childNode(withName: "htBNQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNQBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPrairieChickenMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBNQDew(on root: SCNNode) {
        if root.childNode(withName: "htBNQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNQDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPrairieChickenMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBNQGrass(on root: SCNNode) {
        if root.childNode(withName: "htBNQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNQGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPrairieChickenMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBNQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBNQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNQButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPrairieChickenMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBNQStone(on root: SCNNode) {
        if root.childNode(withName: "htBNQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNQStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPrairieChickenMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBNQSoil(on root: SCNNode) {
        if root.childNode(withName: "htBNQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNQSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPrairieChickenMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBNQCloth(on root: SCNNode) {
        if root.childNode(withName: "htBNQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNQCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPrairieChickenMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBNQBase(on root: SCNNode) {
        if root.childNode(withName: "htBNQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNQBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPrairieChickenMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBNQShadow(on root: SCNNode) {
        if root.childNode(withName: "htBNQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNQShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPrairieChickenMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPrairieChickenMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
