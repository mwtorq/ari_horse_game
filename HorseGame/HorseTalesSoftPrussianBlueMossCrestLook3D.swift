import SceneKit
import UIKit

/// Soft HT SoftPrussianBlueMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPrussianBlueMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEFYBlooms(on: root)
        addEFYStems(on: root)
        addEFYLeaves(on: root)
        addEFYBees(on: root)
        addEFYDew(on: root)
        addEFYGrass(on: root)
        addEFYButterfly(on: root)
        addEFYStone(on: root)
        addEFYSoil(on: root)
        addEFYCloth(on: root)
        addEFYBase(on: root)
        addEFYShadow(on: root)
        polishSoftPrussianBlueMossCrestMaterials(on: root)
    }

    private static func addEFYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEFYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFYBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPrussianBlueMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEFYStems(on root: SCNNode) {
        if root.childNode(withName: "htEFYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFYStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPrussianBlueMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEFYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEFYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFYLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPrussianBlueMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEFYBees(on root: SCNNode) {
        if root.childNode(withName: "htEFYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFYBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPrussianBlueMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEFYDew(on root: SCNNode) {
        if root.childNode(withName: "htEFYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFYDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPrussianBlueMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEFYGrass(on root: SCNNode) {
        if root.childNode(withName: "htEFYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFYGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPrussianBlueMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEFYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEFYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFYButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPrussianBlueMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEFYStone(on root: SCNNode) {
        if root.childNode(withName: "htEFYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFYStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPrussianBlueMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEFYSoil(on root: SCNNode) {
        if root.childNode(withName: "htEFYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFYSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPrussianBlueMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEFYCloth(on root: SCNNode) {
        if root.childNode(withName: "htEFYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFYCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPrussianBlueMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEFYBase(on root: SCNNode) {
        if root.childNode(withName: "htEFYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFYBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPrussianBlueMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEFYShadow(on root: SCNNode) {
        if root.childNode(withName: "htEFYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFYShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPrussianBlueMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPrussianBlueMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
