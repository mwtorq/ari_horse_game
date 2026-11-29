import SceneKit
import UIKit

/// Soft HT SoftCattleGridMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCattleGridMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addZweBlooms(on: root)
        addZweStems(on: root)
        addZweLeaves(on: root)
        addZweBees(on: root)
        addZweDew(on: root)
        addZweGrass(on: root)
        addZweButterfly(on: root)
        addZweStone(on: root)
        addZweSoil(on: root)
        addZweCloth(on: root)
        addZweBase(on: root)
        addZweShadow(on: root)
        polishSoftCattleGridMossCrestMaterials(on: root)
    }

    private static func addZweBlooms(on root: SCNNode) {
        if root.childNode(withName: "htZweBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZweBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softCattleGridMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZweStems(on root: SCNNode) {
        if root.childNode(withName: "htZweStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZweStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softCattleGridMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZweLeaves(on root: SCNNode) {
        if root.childNode(withName: "htZweLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZweLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softCattleGridMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addZweBees(on root: SCNNode) {
        if root.childNode(withName: "htZweBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZweBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softCattleGridMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZweDew(on root: SCNNode) {
        if root.childNode(withName: "htZweDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZweDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softCattleGridMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addZweGrass(on root: SCNNode) {
        if root.childNode(withName: "htZweGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZweGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softCattleGridMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addZweButterfly(on root: SCNNode) {
        if root.childNode(withName: "htZweButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZweButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softCattleGridMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZweStone(on root: SCNNode) {
        if root.childNode(withName: "htZweStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZweStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softCattleGridMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZweSoil(on root: SCNNode) {
        if root.childNode(withName: "htZweSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZweSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCattleGridMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZweCloth(on root: SCNNode) {
        if root.childNode(withName: "htZweCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZweCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCattleGridMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZweBase(on root: SCNNode) {
        if root.childNode(withName: "htZweBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZweBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCattleGridMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZweShadow(on root: SCNNode) {
        if root.childNode(withName: "htZweShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZweShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCattleGridMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCattleGridMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
