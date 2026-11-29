import SceneKit
import UIKit

/// Soft HT SoftBritishSoldierCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBritishSoldierCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBrjBlooms(on: root)
        addBrjStems(on: root)
        addBrjLeaves(on: root)
        addBrjBees(on: root)
        addBrjDew(on: root)
        addBrjGrass(on: root)
        addBrjButterfly(on: root)
        addBrjStone(on: root)
        addBrjSoil(on: root)
        addBrjCloth(on: root)
        addBrjBase(on: root)
        addBrjShadow(on: root)
        polishSoftBritishSoldierCrestMaterials(on: root)
    }

    private static func addBrjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBrjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrjBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBritishSoldierCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBrjStems(on root: SCNNode) {
        if root.childNode(withName: "htBrjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrjStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBritishSoldierCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBrjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBrjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrjLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBritishSoldierCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBrjBees(on root: SCNNode) {
        if root.childNode(withName: "htBrjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrjBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBritishSoldierCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBrjDew(on root: SCNNode) {
        if root.childNode(withName: "htBrjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrjDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBritishSoldierCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBrjGrass(on root: SCNNode) {
        if root.childNode(withName: "htBrjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrjGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBritishSoldierCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBrjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBrjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrjButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBritishSoldierCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBrjStone(on root: SCNNode) {
        if root.childNode(withName: "htBrjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrjStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBritishSoldierCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBrjSoil(on root: SCNNode) {
        if root.childNode(withName: "htBrjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrjSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBritishSoldierCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBrjCloth(on root: SCNNode) {
        if root.childNode(withName: "htBrjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrjCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBritishSoldierCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBrjBase(on root: SCNNode) {
        if root.childNode(withName: "htBrjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrjBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBritishSoldierCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBrjShadow(on root: SCNNode) {
        if root.childNode(withName: "htBrjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrjShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBritishSoldierCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBritishSoldierCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
