import SceneKit
import UIKit

/// Soft HT QueenAnneLace accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesQueenAnneLaceLook3D {

    static func applyAll(on root: SCNNode) {
        addQalBlooms(on: root)
        addQalStems(on: root)
        addQalLeaves(on: root)
        addQalBees(on: root)
        addQalDew(on: root)
        addQalGrass(on: root)
        addQalButterfly(on: root)
        addQalStone(on: root)
        addQalSoil(on: root)
        addQalCloth(on: root)
        addQalBase(on: root)
        addQalShadow(on: root)
        polishQueenAnneLaceMaterials(on: root)
    }

    private static func addQalBlooms(on root: SCNNode) {
        if root.childNode(withName: "htQalBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQalBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.queenAnneLaceBloom(index: i)
            b.position = SCNVector3(p.x + -0.7 + Float(i % 4) * 0.12, 0.22, p.z + 0.25 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQalStems(on root: SCNNode) {
        if root.childNode(withName: "htQalStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQalStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.queenAnneLaceStem(index: i)
            st.position = SCNVector3(p.x + -0.7 + Float(i % 4) * 0.12, 0.11, p.z + 0.25 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQalLeaves(on root: SCNNode) {
        if root.childNode(withName: "htQalLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQalLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.queenAnneLaceLeaf(index: i)
            l.position = SCNVector3(p.x + -0.75 + Float(i) * 0.12, 0.25, p.z + 0.2)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addQalBees(on root: SCNNode) {
        if root.childNode(withName: "htQalBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQalBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.queenAnneLaceBee(index: i)
            b.position = SCNVector3(p.x + -0.6 + Float(i) * 0.12, 0.32, p.z + 0.35)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQalDew(on root: SCNNode) {
        if root.childNode(withName: "htQalDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQalDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.queenAnneLaceDew(index: i)
            d.position = SCNVector3(p.x + -0.6499999999999999 + Float(i) * 0.08, 0.12, p.z + 0.3)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addQalGrass(on root: SCNNode) {
        if root.childNode(withName: "htQalGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQalGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.queenAnneLaceGrass(index: i)
            g.position = SCNVector3(p.x + -0.7999999999999999 + Float(i) * 0.1, 0.24, p.z + 0.15)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addQalButterfly(on root: SCNNode) {
        if root.childNode(withName: "htQalButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQalButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.queenAnneLaceButterfly(index: i)
            b.position = SCNVector3(p.x + -0.5499999999999999 + Float(i) * 0.2, 0.38, p.z + 0.4)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQalStone(on root: SCNNode) {
        if root.childNode(withName: "htQalStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQalStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.queenAnneLaceStone(index: i)
            st.position = SCNVector3(p.x + -0.85 + Float(i) * 0.18, 0.05, p.z + 0.4)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQalSoil(on root: SCNNode) {
        if root.childNode(withName: "htQalSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQalSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let so = GeometryKit3D.queenAnneLaceSoil()
        so.position = SCNVector3(p.x + -0.5499999999999999, 0.03, p.z + 0.3)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addQalCloth(on root: SCNNode) {
        if root.childNode(withName: "htQalCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQalCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let c = GeometryKit3D.queenAnneLaceCloth()
        c.position = SCNVector3(p.x + -0.5499999999999999, 0.04, p.z + 0.3)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addQalBase(on root: SCNNode) {
        if root.childNode(withName: "htQalBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQalBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let b = GeometryKit3D.queenAnneLaceBase()
        b.position = SCNVector3(p.x + -0.5499999999999999, 0.01, p.z + 0.3)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addQalShadow(on root: SCNNode) {
        if root.childNode(withName: "htQalShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQalShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let sh = GeometryKit3D.queenAnneLaceShadow()
        sh.position = SCNVector3(p.x + -0.5499999999999999, 0.005, p.z + 0.3)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishQueenAnneLaceMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
