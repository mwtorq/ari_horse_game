import SceneKit
import UIKit

/// Soft HT SoftRodOvenMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRodOvenMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEHYBlooms(on: root)
        addEHYStems(on: root)
        addEHYLeaves(on: root)
        addEHYBees(on: root)
        addEHYDew(on: root)
        addEHYGrass(on: root)
        addEHYButterfly(on: root)
        addEHYStone(on: root)
        addEHYSoil(on: root)
        addEHYCloth(on: root)
        addEHYBase(on: root)
        addEHYShadow(on: root)
        polishSoftRodOvenMossCrestMaterials(on: root)
    }

    private static func addEHYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEHYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHYBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softRodOvenMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEHYStems(on root: SCNNode) {
        if root.childNode(withName: "htEHYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHYStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softRodOvenMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEHYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEHYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHYLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softRodOvenMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEHYBees(on root: SCNNode) {
        if root.childNode(withName: "htEHYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHYBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softRodOvenMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEHYDew(on root: SCNNode) {
        if root.childNode(withName: "htEHYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHYDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softRodOvenMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEHYGrass(on root: SCNNode) {
        if root.childNode(withName: "htEHYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHYGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softRodOvenMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEHYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEHYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHYButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softRodOvenMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEHYStone(on root: SCNNode) {
        if root.childNode(withName: "htEHYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHYStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softRodOvenMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEHYSoil(on root: SCNNode) {
        if root.childNode(withName: "htEHYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHYSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRodOvenMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEHYCloth(on root: SCNNode) {
        if root.childNode(withName: "htEHYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHYCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRodOvenMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEHYBase(on root: SCNNode) {
        if root.childNode(withName: "htEHYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHYBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRodOvenMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEHYShadow(on root: SCNNode) {
        if root.childNode(withName: "htEHYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHYShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRodOvenMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRodOvenMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
