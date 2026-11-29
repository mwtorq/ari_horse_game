import SceneKit
import UIKit

/// Soft HT SoftSweatScrapeWashMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSweatScrapeWashMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFRVBlooms(on: root)
        addFRVStems(on: root)
        addFRVLeaves(on: root)
        addFRVBees(on: root)
        addFRVDew(on: root)
        addFRVGrass(on: root)
        addFRVButterfly(on: root)
        addFRVStone(on: root)
        addFRVSoil(on: root)
        addFRVCloth(on: root)
        addFRVBase(on: root)
        addFRVShadow(on: root)
        polishSoftSweatScrapeWashMossCrestMaterials(on: root)
    }

    private static func addFRVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFRVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRVBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softSweatScrapeWashMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFRVStems(on root: SCNNode) {
        if root.childNode(withName: "htFRVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRVStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softSweatScrapeWashMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFRVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFRVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRVLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softSweatScrapeWashMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFRVBees(on root: SCNNode) {
        if root.childNode(withName: "htFRVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRVBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softSweatScrapeWashMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFRVDew(on root: SCNNode) {
        if root.childNode(withName: "htFRVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRVDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softSweatScrapeWashMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFRVGrass(on root: SCNNode) {
        if root.childNode(withName: "htFRVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRVGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softSweatScrapeWashMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFRVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFRVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRVButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softSweatScrapeWashMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFRVStone(on root: SCNNode) {
        if root.childNode(withName: "htFRVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRVStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softSweatScrapeWashMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFRVSoil(on root: SCNNode) {
        if root.childNode(withName: "htFRVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRVSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSweatScrapeWashMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFRVCloth(on root: SCNNode) {
        if root.childNode(withName: "htFRVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRVCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSweatScrapeWashMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFRVBase(on root: SCNNode) {
        if root.childNode(withName: "htFRVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRVBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSweatScrapeWashMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFRVShadow(on root: SCNNode) {
        if root.childNode(withName: "htFRVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRVShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSweatScrapeWashMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSweatScrapeWashMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
