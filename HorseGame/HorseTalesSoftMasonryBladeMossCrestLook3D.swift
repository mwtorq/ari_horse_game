import SceneKit
import UIKit

/// Soft HT SoftMasonryBladeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMasonryBladeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDJXBlooms(on: root)
        addDJXStems(on: root)
        addDJXLeaves(on: root)
        addDJXBees(on: root)
        addDJXDew(on: root)
        addDJXGrass(on: root)
        addDJXButterfly(on: root)
        addDJXStone(on: root)
        addDJXSoil(on: root)
        addDJXCloth(on: root)
        addDJXBase(on: root)
        addDJXShadow(on: root)
        polishSoftMasonryBladeMossCrestMaterials(on: root)
    }

    private static func addDJXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDJXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJXBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softMasonryBladeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDJXStems(on root: SCNNode) {
        if root.childNode(withName: "htDJXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJXStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softMasonryBladeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDJXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDJXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJXLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softMasonryBladeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDJXBees(on root: SCNNode) {
        if root.childNode(withName: "htDJXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJXBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softMasonryBladeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDJXDew(on root: SCNNode) {
        if root.childNode(withName: "htDJXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJXDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softMasonryBladeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDJXGrass(on root: SCNNode) {
        if root.childNode(withName: "htDJXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJXGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softMasonryBladeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDJXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDJXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJXButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softMasonryBladeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDJXStone(on root: SCNNode) {
        if root.childNode(withName: "htDJXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJXStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softMasonryBladeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDJXSoil(on root: SCNNode) {
        if root.childNode(withName: "htDJXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJXSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMasonryBladeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDJXCloth(on root: SCNNode) {
        if root.childNode(withName: "htDJXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJXCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMasonryBladeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDJXBase(on root: SCNNode) {
        if root.childNode(withName: "htDJXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJXBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMasonryBladeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDJXShadow(on root: SCNNode) {
        if root.childNode(withName: "htDJXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJXShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMasonryBladeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMasonryBladeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
