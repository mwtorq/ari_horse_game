import SceneKit
import UIKit

/// Soft HT FireflyGlow accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesFireflyGlowLook3D {

    static func applyAll(on root: SCNNode) {
        addFigBlooms(on: root)
        addFigStems(on: root)
        addFigLeaves(on: root)
        addFigBees(on: root)
        addFigDew(on: root)
        addFigGrass(on: root)
        addFigButterfly(on: root)
        addFigStone(on: root)
        addFigSoil(on: root)
        addFigCloth(on: root)
        addFigBase(on: root)
        addFigShadow(on: root)
        polishFireflyGlowMaterials(on: root)
    }

    private static func addFigBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFigBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFigBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.fireflyGlowBloom(index: i)
            b.position = SCNVector3(p.x + -0.7 + Float(i % 4) * 0.12, 0.22, p.z + 0.5 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFigStems(on root: SCNNode) {
        if root.childNode(withName: "htFigStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFigStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let s = GeometryKit3D.fireflyGlowStem(index: i)
            s.position = SCNVector3(p.x + -0.7 + Float(i % 4) * 0.12, 0.1, p.z + 0.5 + Float(i / 4) * 0.12)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addFigLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFigLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFigLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.fireflyGlowLeaf(index: i)
            l.position = SCNVector3(p.x + -0.75 + Float(i) * 0.12, 0.25, p.z + 0.45)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFigBees(on root: SCNNode) {
        if root.childNode(withName: "htFigBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFigBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.fireflyGlowBee(index: i)
            b.position = SCNVector3(p.x + -0.6 + Float(i) * 0.12, 0.35, p.z + 0.6)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFigDew(on root: SCNNode) {
        if root.childNode(withName: "htFigDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFigDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.fireflyGlowDew(index: i)
            d.position = SCNVector3(p.x + -0.6499999999999999 + Float(i) * 0.08, 0.2, p.z + 0.55)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFigGrass(on root: SCNNode) {
        if root.childNode(withName: "htFigGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFigGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.fireflyGlowGrass(index: i)
            g.position = SCNVector3(p.x + -0.7999999999999999 + Float(i) * 0.1, 0.24, p.z + 0.4)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFigButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFigButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFigButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.fireflyGlowButterfly(index: i)
            b.position = SCNVector3(p.x + -0.5499999999999999 + Float(i) * 0.2, 0.41, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFigStone(on root: SCNNode) {
        if root.childNode(withName: "htFigStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFigStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.fireflyGlowStone(index: i)
            st.position = SCNVector3(p.x + -0.85 + Float(i) * 0.18, 0.05, p.z + 0.65)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFigSoil(on root: SCNNode) {
        if root.childNode(withName: "htFigSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFigSoil"
        let p = WorldCoords3D.place(.forest)
        let so = GeometryKit3D.fireflyGlowSoil()
        so.position = SCNVector3(p.x + -0.5499999999999999, 0.03, p.z + 0.55)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addFigCloth(on root: SCNNode) {
        if root.childNode(withName: "htFigCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFigCloth"
        let p = WorldCoords3D.place(.forest)
        let c = GeometryKit3D.fireflyGlowCloth()
        c.position = SCNVector3(p.x + -0.5499999999999999, 0.04, p.z + 0.55)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addFigBase(on root: SCNNode) {
        if root.childNode(withName: "htFigBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFigBase"
        let p = WorldCoords3D.place(.forest)
        let b = GeometryKit3D.fireflyGlowBase()
        b.position = SCNVector3(p.x + -0.5499999999999999, 0.01, p.z + 0.55)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addFigShadow(on root: SCNNode) {
        if root.childNode(withName: "htFigShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFigShadow"
        let p = WorldCoords3D.place(.forest)
        let sh = GeometryKit3D.fireflyGlowShadow()
        sh.position = SCNVector3(p.x + -0.5499999999999999, 0.005, p.z + 0.55)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishFireflyGlowMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
