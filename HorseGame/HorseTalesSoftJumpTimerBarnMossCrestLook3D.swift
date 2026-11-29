import SceneKit
import UIKit

/// Soft HT SoftJumpTimerBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJumpTimerBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHEYBlooms(on: root)
        addHEYStems(on: root)
        addHEYLeaves(on: root)
        addHEYBees(on: root)
        addHEYDew(on: root)
        addHEYGrass(on: root)
        addHEYButterfly(on: root)
        addHEYStone(on: root)
        addHEYSoil(on: root)
        addHEYCloth(on: root)
        addHEYBase(on: root)
        addHEYShadow(on: root)
        polishSoftJumpTimerBarnMossCrestMaterials(on: root)
    }

    private static func addHEYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHEYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEYBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softJumpTimerBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHEYStems(on root: SCNNode) {
        if root.childNode(withName: "htHEYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEYStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softJumpTimerBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHEYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHEYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEYLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softJumpTimerBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHEYBees(on root: SCNNode) {
        if root.childNode(withName: "htHEYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEYBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softJumpTimerBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHEYDew(on root: SCNNode) {
        if root.childNode(withName: "htHEYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEYDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softJumpTimerBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHEYGrass(on root: SCNNode) {
        if root.childNode(withName: "htHEYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEYGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softJumpTimerBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHEYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHEYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEYButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softJumpTimerBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHEYStone(on root: SCNNode) {
        if root.childNode(withName: "htHEYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEYStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softJumpTimerBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHEYSoil(on root: SCNNode) {
        if root.childNode(withName: "htHEYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEYSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softJumpTimerBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHEYCloth(on root: SCNNode) {
        if root.childNode(withName: "htHEYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEYCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softJumpTimerBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHEYBase(on root: SCNNode) {
        if root.childNode(withName: "htHEYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEYBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softJumpTimerBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHEYShadow(on root: SCNNode) {
        if root.childNode(withName: "htHEYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEYShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softJumpTimerBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJumpTimerBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
