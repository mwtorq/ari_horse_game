import SceneKit
import UIKit

/// Soft HT SoftShavingBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShavingBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDYYBlooms(on: root)
        addDYYStems(on: root)
        addDYYLeaves(on: root)
        addDYYBees(on: root)
        addDYYDew(on: root)
        addDYYGrass(on: root)
        addDYYButterfly(on: root)
        addDYYStone(on: root)
        addDYYSoil(on: root)
        addDYYCloth(on: root)
        addDYYBase(on: root)
        addDYYShadow(on: root)
        polishSoftShavingBrushMossCrestMaterials(on: root)
    }

    private static func addDYYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDYYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYYBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softShavingBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDYYStems(on root: SCNNode) {
        if root.childNode(withName: "htDYYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYYStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softShavingBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDYYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDYYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYYLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softShavingBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDYYBees(on root: SCNNode) {
        if root.childNode(withName: "htDYYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYYBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softShavingBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDYYDew(on root: SCNNode) {
        if root.childNode(withName: "htDYYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYYDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softShavingBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDYYGrass(on root: SCNNode) {
        if root.childNode(withName: "htDYYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYYGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softShavingBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDYYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDYYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYYButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softShavingBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDYYStone(on root: SCNNode) {
        if root.childNode(withName: "htDYYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYYStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softShavingBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDYYSoil(on root: SCNNode) {
        if root.childNode(withName: "htDYYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYYSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShavingBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDYYCloth(on root: SCNNode) {
        if root.childNode(withName: "htDYYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYYCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShavingBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDYYBase(on root: SCNNode) {
        if root.childNode(withName: "htDYYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYYBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShavingBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDYYShadow(on root: SCNNode) {
        if root.childNode(withName: "htDYYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYYShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShavingBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShavingBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
