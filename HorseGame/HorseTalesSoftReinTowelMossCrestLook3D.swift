import SceneKit
import UIKit

/// Soft HT SoftReinTowelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftReinTowelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHUQBlooms(on: root)
        addHUQStems(on: root)
        addHUQLeaves(on: root)
        addHUQBees(on: root)
        addHUQDew(on: root)
        addHUQGrass(on: root)
        addHUQButterfly(on: root)
        addHUQStone(on: root)
        addHUQSoil(on: root)
        addHUQCloth(on: root)
        addHUQBase(on: root)
        addHUQShadow(on: root)
        polishSoftReinTowelMossCrestMaterials(on: root)
    }

    private static func addHUQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHUQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUQBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softReinTowelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHUQStems(on root: SCNNode) {
        if root.childNode(withName: "htHUQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUQStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softReinTowelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHUQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHUQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUQLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softReinTowelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHUQBees(on root: SCNNode) {
        if root.childNode(withName: "htHUQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUQBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softReinTowelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHUQDew(on root: SCNNode) {
        if root.childNode(withName: "htHUQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUQDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softReinTowelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHUQGrass(on root: SCNNode) {
        if root.childNode(withName: "htHUQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUQGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softReinTowelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHUQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHUQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUQButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softReinTowelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHUQStone(on root: SCNNode) {
        if root.childNode(withName: "htHUQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUQStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softReinTowelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHUQSoil(on root: SCNNode) {
        if root.childNode(withName: "htHUQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUQSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softReinTowelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHUQCloth(on root: SCNNode) {
        if root.childNode(withName: "htHUQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUQCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softReinTowelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHUQBase(on root: SCNNode) {
        if root.childNode(withName: "htHUQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUQBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softReinTowelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHUQShadow(on root: SCNNode) {
        if root.childNode(withName: "htHUQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUQShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softReinTowelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftReinTowelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
