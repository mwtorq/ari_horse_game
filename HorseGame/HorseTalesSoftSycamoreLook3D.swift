import SceneKit
import UIKit

/// Soft HT SoftSycamore accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSycamoreLook3D {

    static func applyAll(on root: SCNNode) {
        addSycBlooms(on: root)
        addSycStems(on: root)
        addSycLeaves(on: root)
        addSycBees(on: root)
        addSycDew(on: root)
        addSycGrass(on: root)
        addSycButterfly(on: root)
        addSycStone(on: root)
        addSycSoil(on: root)
        addSycCloth(on: root)
        addSycBase(on: root)
        addSycShadow(on: root)
        polishSoftSycamoreMaterials(on: root)
    }

    private static func addSycBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSycBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSycBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softSycamoreBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSycStems(on root: SCNNode) {
        if root.childNode(withName: "htSycStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSycStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softSycamoreStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSycLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSycLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSycLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softSycamoreLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSycBees(on root: SCNNode) {
        if root.childNode(withName: "htSycBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSycBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softSycamoreBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSycDew(on root: SCNNode) {
        if root.childNode(withName: "htSycDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSycDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softSycamoreDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSycGrass(on root: SCNNode) {
        if root.childNode(withName: "htSycGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSycGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softSycamoreGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSycButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSycButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSycButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softSycamoreButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSycStone(on root: SCNNode) {
        if root.childNode(withName: "htSycStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSycStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softSycamoreStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSycSoil(on root: SCNNode) {
        if root.childNode(withName: "htSycSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSycSoil"
        let p = WorldCoords3D.place(.forest)
        let so = GeometryKit3D.softSycamoreSoil()
        so.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addSycCloth(on root: SCNNode) {
        if root.childNode(withName: "htSycCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSycCloth"
        let p = WorldCoords3D.place(.forest)
        let c = GeometryKit3D.softSycamoreCloth()
        c.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addSycBase(on root: SCNNode) {
        if root.childNode(withName: "htSycBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSycBase"
        let p = WorldCoords3D.place(.forest)
        let b = GeometryKit3D.softSycamoreBase()
        b.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addSycShadow(on root: SCNNode) {
        if root.childNode(withName: "htSycShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSycShadow"
        let p = WorldCoords3D.place(.forest)
        let sh = GeometryKit3D.softSycamoreShadow()
        sh.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishSoftSycamoreMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
