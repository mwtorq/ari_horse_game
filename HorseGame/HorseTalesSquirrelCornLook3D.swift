import SceneKit
import UIKit

/// Soft HT SquirrelCorn accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSquirrelCornLook3D {

    static func applyAll(on root: SCNNode) {
        addSqcBlooms(on: root)
        addSqcStems(on: root)
        addSqcLeaves(on: root)
        addSqcBees(on: root)
        addSqcDew(on: root)
        addSqcGrass(on: root)
        addSqcButterfly(on: root)
        addSqcStone(on: root)
        addSqcSoil(on: root)
        addSqcCloth(on: root)
        addSqcBase(on: root)
        addSqcShadow(on: root)
        polishSquirrelCornMaterials(on: root)
    }

    private static func addSqcBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSqcBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqcBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.squirrelCornBloom(index: i)
            b.position = SCNVector3(p.x + -0.55 + Float(i % 4) * 0.12, 0.12, p.z + -0.35 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSqcStems(on root: SCNNode) {
        if root.childNode(withName: "htSqcStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqcStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.squirrelCornStem(index: i)
            st.position = SCNVector3(p.x + -0.55 + Float(i % 4) * 0.12, 0.06, p.z + -0.35 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSqcLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSqcLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqcLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.squirrelCornLeaf(index: i)
            l.position = SCNVector3(p.x + -0.6 + Float(i) * 0.12, 0.15, p.z + -0.4)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSqcBees(on root: SCNNode) {
        if root.childNode(withName: "htSqcBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqcBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.squirrelCornBee(index: i)
            b.position = SCNVector3(p.x + -0.45 + Float(i) * 0.12, 0.2, p.z + -0.25)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSqcDew(on root: SCNNode) {
        if root.childNode(withName: "htSqcDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqcDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.squirrelCornDew(index: i)
            d.position = SCNVector3(p.x + -0.5 + Float(i) * 0.08, 0.07, p.z + -0.3)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSqcGrass(on root: SCNNode) {
        if root.childNode(withName: "htSqcGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqcGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.squirrelCornGrass(index: i)
            g.position = SCNVector3(p.x + -0.65 + Float(i) * 0.1, 0.14, p.z + -0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSqcButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSqcButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqcButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.squirrelCornButterfly(index: i)
            b.position = SCNVector3(p.x + -0.4 + Float(i) * 0.2, 0.26, p.z + -0.2)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSqcStone(on root: SCNNode) {
        if root.childNode(withName: "htSqcStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqcStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.squirrelCornStone(index: i)
            st.position = SCNVector3(p.x + -0.7 + Float(i) * 0.18, 0.05, p.z + -0.2)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSqcSoil(on root: SCNNode) {
        if root.childNode(withName: "htSqcSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqcSoil"
        let p = WorldCoords3D.place(.forest)
        let so = GeometryKit3D.squirrelCornSoil()
        so.position = SCNVector3(p.x + -0.4, 0.03, p.z + -0.3)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addSqcCloth(on root: SCNNode) {
        if root.childNode(withName: "htSqcCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqcCloth"
        let p = WorldCoords3D.place(.forest)
        let c = GeometryKit3D.squirrelCornCloth()
        c.position = SCNVector3(p.x + -0.4, 0.04, p.z + -0.3)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addSqcBase(on root: SCNNode) {
        if root.childNode(withName: "htSqcBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqcBase"
        let p = WorldCoords3D.place(.forest)
        let b = GeometryKit3D.squirrelCornBase()
        b.position = SCNVector3(p.x + -0.4, 0.01, p.z + -0.3)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addSqcShadow(on root: SCNNode) {
        if root.childNode(withName: "htSqcShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqcShadow"
        let p = WorldCoords3D.place(.forest)
        let sh = GeometryKit3D.squirrelCornShadow()
        sh.position = SCNVector3(p.x + -0.4, 0.005, p.z + -0.3)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishSquirrelCornMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
