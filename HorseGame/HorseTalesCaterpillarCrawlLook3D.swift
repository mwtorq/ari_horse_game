import SceneKit
import UIKit

/// Soft HT CaterpillarCrawl accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesCaterpillarCrawlLook3D {

    static func applyAll(on root: SCNNode) {
        addCtcBlooms(on: root)
        addCtcStems(on: root)
        addCtcLeaves(on: root)
        addCtcBees(on: root)
        addCtcDew(on: root)
        addCtcGrass(on: root)
        addCtcButterfly(on: root)
        addCtcStone(on: root)
        addCtcSoil(on: root)
        addCtcCloth(on: root)
        addCtcBase(on: root)
        addCtcShadow(on: root)
        polishCaterpillarCrawlMaterials(on: root)
    }

    private static func addCtcBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCtcBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtcBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.caterpillarCrawlBloom(index: i)
            b.position = SCNVector3(p.x + 0.6 + Float(i % 4) * 0.12, 0.05, p.z + -0.35 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCtcStems(on root: SCNNode) {
        if root.childNode(withName: "htCtcStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtcStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.caterpillarCrawlStem(index: i)
            st.position = SCNVector3(p.x + 0.6 + Float(i % 4) * 0.12, 0.02, p.z + -0.35 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCtcLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCtcLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtcLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.caterpillarCrawlLeaf(index: i)
            l.position = SCNVector3(p.x + 0.5499999999999999 + Float(i) * 0.12, 0.08, p.z + -0.39999999999999997)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCtcBees(on root: SCNNode) {
        if root.childNode(withName: "htCtcBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtcBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.caterpillarCrawlBee(index: i)
            b.position = SCNVector3(p.x + 0.7 + Float(i) * 0.12, 0.12, p.z + -0.24999999999999997)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCtcDew(on root: SCNNode) {
        if root.childNode(withName: "htCtcDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtcDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.caterpillarCrawlDew(index: i)
            d.position = SCNVector3(p.x + 0.65 + Float(i) * 0.08, 0.03, p.z + -0.3)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCtcGrass(on root: SCNNode) {
        if root.childNode(withName: "htCtcGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtcGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.caterpillarCrawlGrass(index: i)
            g.position = SCNVector3(p.x + 0.5 + Float(i) * 0.1, 0.07, p.z + -0.44999999999999996)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCtcButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCtcButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtcButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.caterpillarCrawlButterfly(index: i)
            b.position = SCNVector3(p.x + 0.75 + Float(i) * 0.2, 0.18, p.z + -0.19999999999999998)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCtcStone(on root: SCNNode) {
        if root.childNode(withName: "htCtcStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtcStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.caterpillarCrawlStone(index: i)
            st.position = SCNVector3(p.x + 0.44999999999999996 + Float(i) * 0.18, 0.05, p.z + -0.19999999999999998)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCtcSoil(on root: SCNNode) {
        if root.childNode(withName: "htCtcSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtcSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let so = GeometryKit3D.caterpillarCrawlSoil()
        so.position = SCNVector3(p.x + 0.75, 0.03, p.z + -0.3)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addCtcCloth(on root: SCNNode) {
        if root.childNode(withName: "htCtcCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtcCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let c = GeometryKit3D.caterpillarCrawlCloth()
        c.position = SCNVector3(p.x + 0.75, 0.04, p.z + -0.3)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addCtcBase(on root: SCNNode) {
        if root.childNode(withName: "htCtcBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtcBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let b = GeometryKit3D.caterpillarCrawlBase()
        b.position = SCNVector3(p.x + 0.75, 0.01, p.z + -0.3)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addCtcShadow(on root: SCNNode) {
        if root.childNode(withName: "htCtcShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtcShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let sh = GeometryKit3D.caterpillarCrawlShadow()
        sh.position = SCNVector3(p.x + 0.75, 0.005, p.z + -0.3)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishCaterpillarCrawlMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
