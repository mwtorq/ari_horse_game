import SceneKit
import UIKit

/// Soft HT SoftSnowlineMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSnowlineMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCkyBlooms(on: root)
        addCkyStems(on: root)
        addCkyLeaves(on: root)
        addCkyBees(on: root)
        addCkyDew(on: root)
        addCkyGrass(on: root)
        addCkyButterfly(on: root)
        addCkyStone(on: root)
        addCkySoil(on: root)
        addCkyCloth(on: root)
        addCkyBase(on: root)
        addCkyShadow(on: root)
        polishSoftSnowlineMossCrestMaterials(on: root)
    }

    private static func addCkyBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCkyBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCkyBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSnowlineMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCkyStems(on root: SCNNode) {
        if root.childNode(withName: "htCkyStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCkyStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSnowlineMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCkyLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCkyLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCkyLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSnowlineMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCkyBees(on root: SCNNode) {
        if root.childNode(withName: "htCkyBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCkyBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSnowlineMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCkyDew(on root: SCNNode) {
        if root.childNode(withName: "htCkyDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCkyDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSnowlineMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCkyGrass(on root: SCNNode) {
        if root.childNode(withName: "htCkyGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCkyGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSnowlineMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCkyButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCkyButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCkyButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSnowlineMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCkyStone(on root: SCNNode) {
        if root.childNode(withName: "htCkyStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCkyStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSnowlineMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCkySoil(on root: SCNNode) {
        if root.childNode(withName: "htCkySoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCkySoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSnowlineMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCkyCloth(on root: SCNNode) {
        if root.childNode(withName: "htCkyCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCkyCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSnowlineMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCkyBase(on root: SCNNode) {
        if root.childNode(withName: "htCkyBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCkyBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSnowlineMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCkyShadow(on root: SCNNode) {
        if root.childNode(withName: "htCkyShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCkyShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSnowlineMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSnowlineMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
