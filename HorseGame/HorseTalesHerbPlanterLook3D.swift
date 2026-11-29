import SceneKit
import UIKit

/// Soft HT HerbPlanter accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesHerbPlanterLook3D {

    static func applyAll(on root: SCNNode) {
        addHerBlooms(on: root)
        addHerStems(on: root)
        addHerLeaves(on: root)
        addHerBees(on: root)
        addHerDew(on: root)
        addHerGrass(on: root)
        addHerButterfly(on: root)
        addHerStone(on: root)
        addHerSoil(on: root)
        addHerCloth(on: root)
        addHerBase(on: root)
        addHerShadow(on: root)
        polishHerbPlanterMaterials(on: root)
    }

    private static func addHerBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHerBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHerBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.herbPlanterBloom(index: i)
            b.position = SCNVector3(p.x + 0.7 + Float(i % 4) * 0.12, 0.16, p.z + -0.5 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHerStems(on root: SCNNode) {
        if root.childNode(withName: "htHerStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHerStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let s = GeometryKit3D.herbPlanterStem(index: i)
            s.position = SCNVector3(p.x + 0.7 + Float(i % 4) * 0.12, 0.08, p.z + -0.5 + Float(i / 4) * 0.12)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addHerLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHerLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHerLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.herbPlanterLeaf(index: i)
            l.position = SCNVector3(p.x + 0.6499999999999999 + Float(i) * 0.12, 0.08, p.z + -0.55)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHerBees(on root: SCNNode) {
        if root.childNode(withName: "htHerBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHerBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.herbPlanterBee(index: i)
            b.position = SCNVector3(p.x + 0.7999999999999999 + Float(i) * 0.12, 0.28, p.z + -0.4)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHerDew(on root: SCNNode) {
        if root.childNode(withName: "htHerDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHerDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.herbPlanterDew(index: i)
            d.position = SCNVector3(p.x + 0.75 + Float(i) * 0.08, 0.14, p.z + -0.45)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHerGrass(on root: SCNNode) {
        if root.childNode(withName: "htHerGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHerGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.herbPlanterGrass(index: i)
            g.position = SCNVector3(p.x + 0.6 + Float(i) * 0.1, 0.1, p.z + -0.6)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHerButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHerButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHerButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.herbPlanterButterfly(index: i)
            b.position = SCNVector3(p.x + 0.85 + Float(i) * 0.2, 0.33999999999999997, p.z + -0.35)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHerStone(on root: SCNNode) {
        if root.childNode(withName: "htHerStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHerStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let s = GeometryKit3D.herbPlanterStone(index: i)
            s.position = SCNVector3(p.x + 0.5499999999999999 + Float(i) * 0.18, 0.05, p.z + -0.35)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addHerSoil(on root: SCNNode) {
        if root.childNode(withName: "htHerSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHerSoil"
        let p = WorldCoords3D.place(.house)
        let s = GeometryKit3D.herbPlanterSoil()
        s.position = SCNVector3(p.x + 0.85, 0.03, p.z + -0.45)
        group.addChildNode(s)
        root.addChildNode(group)
    }
    private static func addHerCloth(on root: SCNNode) {
        if root.childNode(withName: "htHerCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHerCloth"
        let p = WorldCoords3D.place(.house)
        let c = GeometryKit3D.herbPlanterCloth()
        c.position = SCNVector3(p.x + 0.85, 0.04, p.z + -0.45)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addHerBase(on root: SCNNode) {
        if root.childNode(withName: "htHerBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHerBase"
        let p = WorldCoords3D.place(.house)
        let b = GeometryKit3D.herbPlanterBase()
        b.position = SCNVector3(p.x + 0.85, 0.01, p.z + -0.45)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addHerShadow(on root: SCNNode) {
        if root.childNode(withName: "htHerShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHerShadow"
        let p = WorldCoords3D.place(.house)
        let sh = GeometryKit3D.herbPlanterShadow()
        sh.position = SCNVector3(p.x + 0.85, 0.005, p.z + -0.45)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishHerbPlanterMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
