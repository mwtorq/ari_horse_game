import SceneKit
import UIKit

/// Soft HT SoftBlanketBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBlanketBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHQYBlooms(on: root)
        addHQYStems(on: root)
        addHQYLeaves(on: root)
        addHQYBees(on: root)
        addHQYDew(on: root)
        addHQYGrass(on: root)
        addHQYButterfly(on: root)
        addHQYStone(on: root)
        addHQYSoil(on: root)
        addHQYCloth(on: root)
        addHQYBase(on: root)
        addHQYShadow(on: root)
        polishSoftBlanketBrushMossCrestMaterials(on: root)
    }

    private static func addHQYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHQYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQYBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBlanketBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHQYStems(on root: SCNNode) {
        if root.childNode(withName: "htHQYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQYStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBlanketBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHQYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHQYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQYLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBlanketBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHQYBees(on root: SCNNode) {
        if root.childNode(withName: "htHQYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQYBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBlanketBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHQYDew(on root: SCNNode) {
        if root.childNode(withName: "htHQYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQYDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBlanketBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHQYGrass(on root: SCNNode) {
        if root.childNode(withName: "htHQYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQYGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBlanketBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHQYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHQYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQYButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBlanketBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHQYStone(on root: SCNNode) {
        if root.childNode(withName: "htHQYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQYStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBlanketBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHQYSoil(on root: SCNNode) {
        if root.childNode(withName: "htHQYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQYSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBlanketBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHQYCloth(on root: SCNNode) {
        if root.childNode(withName: "htHQYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQYCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBlanketBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHQYBase(on root: SCNNode) {
        if root.childNode(withName: "htHQYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQYBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBlanketBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHQYShadow(on root: SCNNode) {
        if root.childNode(withName: "htHQYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQYShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBlanketBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBlanketBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
