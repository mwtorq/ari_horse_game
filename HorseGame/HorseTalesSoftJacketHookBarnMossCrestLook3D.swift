import SceneKit
import UIKit

/// Soft HT SoftJacketHookBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJacketHookBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIIYBlooms(on: root)
        addIIYStems(on: root)
        addIIYLeaves(on: root)
        addIIYBees(on: root)
        addIIYDew(on: root)
        addIIYGrass(on: root)
        addIIYButterfly(on: root)
        addIIYStone(on: root)
        addIIYSoil(on: root)
        addIIYCloth(on: root)
        addIIYBase(on: root)
        addIIYShadow(on: root)
        polishSoftJacketHookBarnMossCrestMaterials(on: root)
    }

    private static func addIIYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIIYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIYBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softJacketHookBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIIYStems(on root: SCNNode) {
        if root.childNode(withName: "htIIYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIYStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softJacketHookBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIIYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIIYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIYLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softJacketHookBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIIYBees(on root: SCNNode) {
        if root.childNode(withName: "htIIYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIYBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softJacketHookBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIIYDew(on root: SCNNode) {
        if root.childNode(withName: "htIIYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIYDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softJacketHookBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIIYGrass(on root: SCNNode) {
        if root.childNode(withName: "htIIYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIYGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softJacketHookBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIIYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIIYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIYButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softJacketHookBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIIYStone(on root: SCNNode) {
        if root.childNode(withName: "htIIYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIYStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softJacketHookBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIIYSoil(on root: SCNNode) {
        if root.childNode(withName: "htIIYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIYSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softJacketHookBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIIYCloth(on root: SCNNode) {
        if root.childNode(withName: "htIIYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIYCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softJacketHookBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIIYBase(on root: SCNNode) {
        if root.childNode(withName: "htIIYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIYBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softJacketHookBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIIYShadow(on root: SCNNode) {
        if root.childNode(withName: "htIIYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIIYShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softJacketHookBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJacketHookBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
