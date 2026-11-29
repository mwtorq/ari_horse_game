import SceneKit
import UIKit

/// Soft HT SoftSphaleriteMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSphaleriteMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBqiBlooms(on: root)
        addBqiStems(on: root)
        addBqiLeaves(on: root)
        addBqiBees(on: root)
        addBqiDew(on: root)
        addBqiGrass(on: root)
        addBqiButterfly(on: root)
        addBqiStone(on: root)
        addBqiSoil(on: root)
        addBqiCloth(on: root)
        addBqiBase(on: root)
        addBqiShadow(on: root)
        polishSoftSphaleriteMossCrestMaterials(on: root)
    }

    private static func addBqiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBqiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBqiBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSphaleriteMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBqiStems(on root: SCNNode) {
        if root.childNode(withName: "htBqiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBqiStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSphaleriteMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBqiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBqiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBqiLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSphaleriteMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBqiBees(on root: SCNNode) {
        if root.childNode(withName: "htBqiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBqiBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSphaleriteMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBqiDew(on root: SCNNode) {
        if root.childNode(withName: "htBqiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBqiDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSphaleriteMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBqiGrass(on root: SCNNode) {
        if root.childNode(withName: "htBqiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBqiGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSphaleriteMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBqiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBqiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBqiButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSphaleriteMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBqiStone(on root: SCNNode) {
        if root.childNode(withName: "htBqiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBqiStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSphaleriteMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBqiSoil(on root: SCNNode) {
        if root.childNode(withName: "htBqiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBqiSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSphaleriteMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBqiCloth(on root: SCNNode) {
        if root.childNode(withName: "htBqiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBqiCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSphaleriteMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBqiBase(on root: SCNNode) {
        if root.childNode(withName: "htBqiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBqiBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSphaleriteMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBqiShadow(on root: SCNNode) {
        if root.childNode(withName: "htBqiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBqiShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSphaleriteMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSphaleriteMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
