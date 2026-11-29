import SceneKit
import UIKit

/// Soft HT SoftCrossRailMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrossRailMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addZquBlooms(on: root)
        addZquStems(on: root)
        addZquLeaves(on: root)
        addZquBees(on: root)
        addZquDew(on: root)
        addZquGrass(on: root)
        addZquButterfly(on: root)
        addZquStone(on: root)
        addZquSoil(on: root)
        addZquCloth(on: root)
        addZquBase(on: root)
        addZquShadow(on: root)
        polishSoftCrossRailMossCrestMaterials(on: root)
    }

    private static func addZquBlooms(on root: SCNNode) {
        if root.childNode(withName: "htZquBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZquBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrossRailMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZquStems(on root: SCNNode) {
        if root.childNode(withName: "htZquStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZquStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrossRailMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZquLeaves(on root: SCNNode) {
        if root.childNode(withName: "htZquLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZquLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrossRailMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addZquBees(on root: SCNNode) {
        if root.childNode(withName: "htZquBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZquBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrossRailMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZquDew(on root: SCNNode) {
        if root.childNode(withName: "htZquDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZquDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrossRailMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addZquGrass(on root: SCNNode) {
        if root.childNode(withName: "htZquGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZquGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrossRailMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addZquButterfly(on root: SCNNode) {
        if root.childNode(withName: "htZquButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZquButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrossRailMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZquStone(on root: SCNNode) {
        if root.childNode(withName: "htZquStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZquStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrossRailMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZquSoil(on root: SCNNode) {
        if root.childNode(withName: "htZquSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZquSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCrossRailMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZquCloth(on root: SCNNode) {
        if root.childNode(withName: "htZquCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZquCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCrossRailMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZquBase(on root: SCNNode) {
        if root.childNode(withName: "htZquBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZquBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCrossRailMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZquShadow(on root: SCNNode) {
        if root.childNode(withName: "htZquShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZquShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCrossRailMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrossRailMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
