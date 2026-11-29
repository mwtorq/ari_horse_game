import SceneKit
import UIKit

/// Soft HT SoftCoatHookRailMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCoatHookRailMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDTYBlooms(on: root)
        addDTYStems(on: root)
        addDTYLeaves(on: root)
        addDTYBees(on: root)
        addDTYDew(on: root)
        addDTYGrass(on: root)
        addDTYButterfly(on: root)
        addDTYStone(on: root)
        addDTYSoil(on: root)
        addDTYCloth(on: root)
        addDTYBase(on: root)
        addDTYShadow(on: root)
        polishSoftCoatHookRailMossCrestMaterials(on: root)
    }

    private static func addDTYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDTYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTYBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softCoatHookRailMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDTYStems(on root: SCNNode) {
        if root.childNode(withName: "htDTYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTYStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softCoatHookRailMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDTYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDTYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTYLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softCoatHookRailMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDTYBees(on root: SCNNode) {
        if root.childNode(withName: "htDTYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTYBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softCoatHookRailMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDTYDew(on root: SCNNode) {
        if root.childNode(withName: "htDTYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTYDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softCoatHookRailMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDTYGrass(on root: SCNNode) {
        if root.childNode(withName: "htDTYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTYGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softCoatHookRailMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDTYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDTYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTYButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softCoatHookRailMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDTYStone(on root: SCNNode) {
        if root.childNode(withName: "htDTYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTYStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softCoatHookRailMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDTYSoil(on root: SCNNode) {
        if root.childNode(withName: "htDTYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTYSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCoatHookRailMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDTYCloth(on root: SCNNode) {
        if root.childNode(withName: "htDTYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTYCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCoatHookRailMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDTYBase(on root: SCNNode) {
        if root.childNode(withName: "htDTYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTYBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCoatHookRailMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDTYShadow(on root: SCNNode) {
        if root.childNode(withName: "htDTYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTYShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCoatHookRailMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCoatHookRailMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
