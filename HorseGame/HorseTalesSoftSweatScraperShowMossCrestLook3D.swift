import SceneKit
import UIKit

/// Soft HT SoftSweatScraperShowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSweatScraperShowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGAQBlooms(on: root)
        addGAQStems(on: root)
        addGAQLeaves(on: root)
        addGAQBees(on: root)
        addGAQDew(on: root)
        addGAQGrass(on: root)
        addGAQButterfly(on: root)
        addGAQStone(on: root)
        addGAQSoil(on: root)
        addGAQCloth(on: root)
        addGAQBase(on: root)
        addGAQShadow(on: root)
        polishSoftSweatScraperShowMossCrestMaterials(on: root)
    }

    private static func addGAQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGAQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAQBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softSweatScraperShowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGAQStems(on root: SCNNode) {
        if root.childNode(withName: "htGAQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAQStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softSweatScraperShowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGAQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGAQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAQLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softSweatScraperShowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGAQBees(on root: SCNNode) {
        if root.childNode(withName: "htGAQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAQBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softSweatScraperShowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGAQDew(on root: SCNNode) {
        if root.childNode(withName: "htGAQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAQDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softSweatScraperShowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGAQGrass(on root: SCNNode) {
        if root.childNode(withName: "htGAQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAQGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softSweatScraperShowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGAQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGAQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAQButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softSweatScraperShowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGAQStone(on root: SCNNode) {
        if root.childNode(withName: "htGAQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAQStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softSweatScraperShowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGAQSoil(on root: SCNNode) {
        if root.childNode(withName: "htGAQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAQSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSweatScraperShowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGAQCloth(on root: SCNNode) {
        if root.childNode(withName: "htGAQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAQCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSweatScraperShowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGAQBase(on root: SCNNode) {
        if root.childNode(withName: "htGAQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAQBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSweatScraperShowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGAQShadow(on root: SCNNode) {
        if root.childNode(withName: "htGAQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAQShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSweatScraperShowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSweatScraperShowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
