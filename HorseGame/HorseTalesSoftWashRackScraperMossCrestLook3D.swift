import SceneKit
import UIKit

/// Soft HT SoftWashRackScraperMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWashRackScraperMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHFKBlooms(on: root)
        addHFKStems(on: root)
        addHFKLeaves(on: root)
        addHFKBees(on: root)
        addHFKDew(on: root)
        addHFKGrass(on: root)
        addHFKButterfly(on: root)
        addHFKStone(on: root)
        addHFKSoil(on: root)
        addHFKCloth(on: root)
        addHFKBase(on: root)
        addHFKShadow(on: root)
        polishSoftWashRackScraperMossCrestMaterials(on: root)
    }

    private static func addHFKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHFKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFKBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softWashRackScraperMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHFKStems(on root: SCNNode) {
        if root.childNode(withName: "htHFKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFKStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softWashRackScraperMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHFKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHFKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFKLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softWashRackScraperMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHFKBees(on root: SCNNode) {
        if root.childNode(withName: "htHFKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFKBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softWashRackScraperMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHFKDew(on root: SCNNode) {
        if root.childNode(withName: "htHFKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFKDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softWashRackScraperMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHFKGrass(on root: SCNNode) {
        if root.childNode(withName: "htHFKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFKGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softWashRackScraperMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHFKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHFKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFKButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softWashRackScraperMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHFKStone(on root: SCNNode) {
        if root.childNode(withName: "htHFKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFKStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softWashRackScraperMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHFKSoil(on root: SCNNode) {
        if root.childNode(withName: "htHFKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFKSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWashRackScraperMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHFKCloth(on root: SCNNode) {
        if root.childNode(withName: "htHFKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFKCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWashRackScraperMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHFKBase(on root: SCNNode) {
        if root.childNode(withName: "htHFKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFKBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWashRackScraperMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHFKShadow(on root: SCNNode) {
        if root.childNode(withName: "htHFKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFKShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWashRackScraperMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWashRackScraperMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
