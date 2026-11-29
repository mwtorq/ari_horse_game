import SceneKit
import UIKit

/// Soft HT SoftFoamBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFoamBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDHNBlooms(on: root)
        addDHNStems(on: root)
        addDHNLeaves(on: root)
        addDHNBees(on: root)
        addDHNDew(on: root)
        addDHNGrass(on: root)
        addDHNButterfly(on: root)
        addDHNStone(on: root)
        addDHNSoil(on: root)
        addDHNCloth(on: root)
        addDHNBase(on: root)
        addDHNShadow(on: root)
        polishSoftFoamBrushMossCrestMaterials(on: root)
    }

    private static func addDHNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDHNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHNBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softFoamBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDHNStems(on root: SCNNode) {
        if root.childNode(withName: "htDHNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHNStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softFoamBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDHNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDHNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHNLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softFoamBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDHNBees(on root: SCNNode) {
        if root.childNode(withName: "htDHNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHNBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softFoamBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDHNDew(on root: SCNNode) {
        if root.childNode(withName: "htDHNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHNDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softFoamBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDHNGrass(on root: SCNNode) {
        if root.childNode(withName: "htDHNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHNGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softFoamBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDHNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDHNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHNButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softFoamBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDHNStone(on root: SCNNode) {
        if root.childNode(withName: "htDHNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHNStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softFoamBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDHNSoil(on root: SCNNode) {
        if root.childNode(withName: "htDHNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHNSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFoamBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDHNCloth(on root: SCNNode) {
        if root.childNode(withName: "htDHNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHNCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFoamBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDHNBase(on root: SCNNode) {
        if root.childNode(withName: "htDHNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHNBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFoamBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDHNShadow(on root: SCNNode) {
        if root.childNode(withName: "htDHNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHNShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFoamBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFoamBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
