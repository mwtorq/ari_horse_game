import SceneKit
import UIKit

/// Soft HT SoftChamomileMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChamomileMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBekBlooms(on: root)
        addBekStems(on: root)
        addBekLeaves(on: root)
        addBekBees(on: root)
        addBekDew(on: root)
        addBekGrass(on: root)
        addBekButterfly(on: root)
        addBekStone(on: root)
        addBekSoil(on: root)
        addBekCloth(on: root)
        addBekBase(on: root)
        addBekShadow(on: root)
        polishSoftChamomileMossCrestMaterials(on: root)
    }

    private static func addBekBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBekBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBekBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softChamomileMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBekStems(on root: SCNNode) {
        if root.childNode(withName: "htBekStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBekStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softChamomileMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBekLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBekLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBekLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softChamomileMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBekBees(on root: SCNNode) {
        if root.childNode(withName: "htBekBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBekBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softChamomileMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBekDew(on root: SCNNode) {
        if root.childNode(withName: "htBekDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBekDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softChamomileMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBekGrass(on root: SCNNode) {
        if root.childNode(withName: "htBekGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBekGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softChamomileMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBekButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBekButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBekButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softChamomileMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBekStone(on root: SCNNode) {
        if root.childNode(withName: "htBekStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBekStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softChamomileMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBekSoil(on root: SCNNode) {
        if root.childNode(withName: "htBekSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBekSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softChamomileMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBekCloth(on root: SCNNode) {
        if root.childNode(withName: "htBekCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBekCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softChamomileMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBekBase(on root: SCNNode) {
        if root.childNode(withName: "htBekBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBekBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softChamomileMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBekShadow(on root: SCNNode) {
        if root.childNode(withName: "htBekShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBekShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softChamomileMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChamomileMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
