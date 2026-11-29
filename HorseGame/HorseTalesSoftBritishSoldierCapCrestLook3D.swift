import SceneKit
import UIKit

/// Soft HT SoftBritishSoldierCapCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBritishSoldierCapCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBrkBlooms(on: root)
        addBrkStems(on: root)
        addBrkLeaves(on: root)
        addBrkBees(on: root)
        addBrkDew(on: root)
        addBrkGrass(on: root)
        addBrkButterfly(on: root)
        addBrkStone(on: root)
        addBrkSoil(on: root)
        addBrkCloth(on: root)
        addBrkBase(on: root)
        addBrkShadow(on: root)
        polishSoftBritishSoldierCapCrestMaterials(on: root)
    }

    private static func addBrkBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBrkBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrkBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBritishSoldierCapCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBrkStems(on root: SCNNode) {
        if root.childNode(withName: "htBrkStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrkStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBritishSoldierCapCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBrkLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBrkLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrkLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBritishSoldierCapCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBrkBees(on root: SCNNode) {
        if root.childNode(withName: "htBrkBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrkBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBritishSoldierCapCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBrkDew(on root: SCNNode) {
        if root.childNode(withName: "htBrkDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrkDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBritishSoldierCapCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBrkGrass(on root: SCNNode) {
        if root.childNode(withName: "htBrkGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrkGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBritishSoldierCapCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBrkButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBrkButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrkButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBritishSoldierCapCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBrkStone(on root: SCNNode) {
        if root.childNode(withName: "htBrkStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrkStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBritishSoldierCapCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBrkSoil(on root: SCNNode) {
        if root.childNode(withName: "htBrkSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrkSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBritishSoldierCapCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBrkCloth(on root: SCNNode) {
        if root.childNode(withName: "htBrkCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrkCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBritishSoldierCapCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBrkBase(on root: SCNNode) {
        if root.childNode(withName: "htBrkBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrkBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBritishSoldierCapCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBrkShadow(on root: SCNNode) {
        if root.childNode(withName: "htBrkShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrkShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBritishSoldierCapCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBritishSoldierCapCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
