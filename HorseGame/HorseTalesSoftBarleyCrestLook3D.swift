import SceneKit
import UIKit

/// Soft HT SoftBarleyCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarleyCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBajBlooms(on: root)
        addBajStems(on: root)
        addBajLeaves(on: root)
        addBajBees(on: root)
        addBajDew(on: root)
        addBajGrass(on: root)
        addBajButterfly(on: root)
        addBajStone(on: root)
        addBajSoil(on: root)
        addBajCloth(on: root)
        addBajBase(on: root)
        addBajShadow(on: root)
        polishSoftBarleyCrestMaterials(on: root)
    }

    private static func addBajBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBajBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBajBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarleyCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBajStems(on root: SCNNode) {
        if root.childNode(withName: "htBajStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBajStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarleyCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBajLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBajLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBajLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarleyCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBajBees(on root: SCNNode) {
        if root.childNode(withName: "htBajBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBajBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarleyCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBajDew(on root: SCNNode) {
        if root.childNode(withName: "htBajDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBajDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarleyCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBajGrass(on root: SCNNode) {
        if root.childNode(withName: "htBajGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBajGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarleyCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBajButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBajButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBajButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarleyCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBajStone(on root: SCNNode) {
        if root.childNode(withName: "htBajStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBajStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarleyCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBajSoil(on root: SCNNode) {
        if root.childNode(withName: "htBajSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBajSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBarleyCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBajCloth(on root: SCNNode) {
        if root.childNode(withName: "htBajCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBajCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBarleyCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBajBase(on root: SCNNode) {
        if root.childNode(withName: "htBajBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBajBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBarleyCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBajShadow(on root: SCNNode) {
        if root.childNode(withName: "htBajShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBajShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBarleyCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarleyCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
