import SceneKit
import UIKit

/// Soft HT SoftBootScraperMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBootScraperMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDquBlooms(on: root)
        addDquStems(on: root)
        addDquLeaves(on: root)
        addDquBees(on: root)
        addDquDew(on: root)
        addDquGrass(on: root)
        addDquButterfly(on: root)
        addDquStone(on: root)
        addDquSoil(on: root)
        addDquCloth(on: root)
        addDquBase(on: root)
        addDquShadow(on: root)
        polishSoftBootScraperMossCrestMaterials(on: root)
    }

    private static func addDquBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDquBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDquBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softBootScraperMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDquStems(on root: SCNNode) {
        if root.childNode(withName: "htDquStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDquStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softBootScraperMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDquLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDquLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDquLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softBootScraperMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDquBees(on root: SCNNode) {
        if root.childNode(withName: "htDquBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDquBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softBootScraperMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDquDew(on root: SCNNode) {
        if root.childNode(withName: "htDquDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDquDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softBootScraperMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDquGrass(on root: SCNNode) {
        if root.childNode(withName: "htDquGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDquGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softBootScraperMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDquButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDquButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDquButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softBootScraperMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDquStone(on root: SCNNode) {
        if root.childNode(withName: "htDquStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDquStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softBootScraperMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDquSoil(on root: SCNNode) {
        if root.childNode(withName: "htDquSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDquSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBootScraperMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDquCloth(on root: SCNNode) {
        if root.childNode(withName: "htDquCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDquCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBootScraperMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDquBase(on root: SCNNode) {
        if root.childNode(withName: "htDquBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDquBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBootScraperMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDquShadow(on root: SCNNode) {
        if root.childNode(withName: "htDquShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDquShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBootScraperMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBootScraperMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
