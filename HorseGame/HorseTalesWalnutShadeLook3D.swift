import SceneKit
import UIKit

/// Soft HT WalnutShade accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesWalnutShadeLook3D {

    static func applyAll(on root: SCNNode) {
        addWalBlooms(on: root)
        addWalStems(on: root)
        addWalLeaves(on: root)
        addWalBees(on: root)
        addWalDew(on: root)
        addWalGrass(on: root)
        addWalButterfly(on: root)
        addWalStone(on: root)
        addWalSoil(on: root)
        addWalCloth(on: root)
        addWalBase(on: root)
        addWalShadow(on: root)
        polishWalnutShadeMaterials(on: root)
    }

    private static func addWalBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWalBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWalBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.walnutShadeBloom(index: i)
            b.position = SCNVector3(p.x + 1.3 + Float(i % 4) * 0.12, 0.5, p.z + 0.6 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWalStems(on root: SCNNode) {
        if root.childNode(withName: "htWalStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWalStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let s = GeometryKit3D.walnutShadeStem(index: i)
            s.position = SCNVector3(p.x + 1.3 + Float(i % 4) * 0.12, 0.25, p.z + 0.6 + Float(i / 4) * 0.12)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addWalLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWalLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWalLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.walnutShadeLeaf(index: i)
            l.position = SCNVector3(p.x + 1.25 + Float(i) * 0.12, 0.1, p.z + 0.5499999999999999)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWalBees(on root: SCNNode) {
        if root.childNode(withName: "htWalBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWalBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.walnutShadeBee(index: i)
            b.position = SCNVector3(p.x + 1.4000000000000001 + Float(i) * 0.12, 0.65, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWalDew(on root: SCNNode) {
        if root.childNode(withName: "htWalDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWalDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.walnutShadeDew(index: i)
            d.position = SCNVector3(p.x + 1.35 + Float(i) * 0.08, 0.48, p.z + 0.65)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWalGrass(on root: SCNNode) {
        if root.childNode(withName: "htWalGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWalGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.walnutShadeGrass(index: i)
            g.position = SCNVector3(p.x + 1.2 + Float(i) * 0.1, 0.1, p.z + 0.5)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWalButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWalButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWalButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.walnutShadeButterfly(index: i)
            b.position = SCNVector3(p.x + 1.45 + Float(i) * 0.2, 0.7, p.z + 0.75)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWalStone(on root: SCNNode) {
        if root.childNode(withName: "htWalStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWalStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let s = GeometryKit3D.walnutShadeStone(index: i)
            s.position = SCNVector3(p.x + 1.1500000000000001 + Float(i) * 0.18, 0.05, p.z + 0.75)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addWalSoil(on root: SCNNode) {
        if root.childNode(withName: "htWalSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWalSoil"
        let p = WorldCoords3D.place(.orchard)
        let s = GeometryKit3D.walnutShadeSoil()
        s.position = SCNVector3(p.x + 1.45, 0.03, p.z + 0.65)
        group.addChildNode(s)
        root.addChildNode(group)
    }
    private static func addWalCloth(on root: SCNNode) {
        if root.childNode(withName: "htWalCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWalCloth"
        let p = WorldCoords3D.place(.orchard)
        let c = GeometryKit3D.walnutShadeCloth()
        c.position = SCNVector3(p.x + 1.45, 0.04, p.z + 0.65)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addWalBase(on root: SCNNode) {
        if root.childNode(withName: "htWalBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWalBase"
        let p = WorldCoords3D.place(.orchard)
        let b = GeometryKit3D.walnutShadeBase()
        b.position = SCNVector3(p.x + 1.45, 0.01, p.z + 0.65)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addWalShadow(on root: SCNNode) {
        if root.childNode(withName: "htWalShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWalShadow"
        let p = WorldCoords3D.place(.orchard)
        let sh = GeometryKit3D.walnutShadeShadow()
        sh.position = SCNVector3(p.x + 1.45, 0.005, p.z + 0.65)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishWalnutShadeMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
