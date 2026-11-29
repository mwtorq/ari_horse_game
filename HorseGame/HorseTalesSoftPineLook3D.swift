import SceneKit
import UIKit

/// Soft HT SoftPine accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPineLook3D {

    static func applyAll(on root: SCNNode) {
        addSpnBlooms(on: root)
        addSpnStems(on: root)
        addSpnLeaves(on: root)
        addSpnBees(on: root)
        addSpnDew(on: root)
        addSpnGrass(on: root)
        addSpnButterfly(on: root)
        addSpnStone(on: root)
        addSpnSoil(on: root)
        addSpnCloth(on: root)
        addSpnBase(on: root)
        addSpnShadow(on: root)
        polishSoftPineMaterials(on: root)
    }

    private static func addSpnBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSpnBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpnBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softPineBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSpnStems(on root: SCNNode) {
        if root.childNode(withName: "htSpnStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpnStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softPineStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSpnLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSpnLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpnLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softPineLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSpnBees(on root: SCNNode) {
        if root.childNode(withName: "htSpnBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpnBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softPineBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSpnDew(on root: SCNNode) {
        if root.childNode(withName: "htSpnDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpnDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softPineDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSpnGrass(on root: SCNNode) {
        if root.childNode(withName: "htSpnGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpnGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softPineGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSpnButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSpnButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpnButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softPineButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSpnStone(on root: SCNNode) {
        if root.childNode(withName: "htSpnStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpnStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softPineStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSpnSoil(on root: SCNNode) {
        if root.childNode(withName: "htSpnSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpnSoil"
        let p = WorldCoords3D.place(.forest)
        let so = GeometryKit3D.softPineSoil()
        so.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addSpnCloth(on root: SCNNode) {
        if root.childNode(withName: "htSpnCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpnCloth"
        let p = WorldCoords3D.place(.forest)
        let c = GeometryKit3D.softPineCloth()
        c.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addSpnBase(on root: SCNNode) {
        if root.childNode(withName: "htSpnBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpnBase"
        let p = WorldCoords3D.place(.forest)
        let b = GeometryKit3D.softPineBase()
        b.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addSpnShadow(on root: SCNNode) {
        if root.childNode(withName: "htSpnShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpnShadow"
        let p = WorldCoords3D.place(.forest)
        let sh = GeometryKit3D.softPineShadow()
        sh.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishSoftPineMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
