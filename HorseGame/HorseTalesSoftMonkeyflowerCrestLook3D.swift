import SceneKit
import UIKit

/// Soft HT SoftMonkeyflowerCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMonkeyflowerCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMfcBlooms(on: root)
        addMfcStems(on: root)
        addMfcLeaves(on: root)
        addMfcBees(on: root)
        addMfcDew(on: root)
        addMfcGrass(on: root)
        addMfcButterfly(on: root)
        addMfcStone(on: root)
        addMfcSoil(on: root)
        addMfcCloth(on: root)
        addMfcBase(on: root)
        addMfcShadow(on: root)
        polishSoftMonkeyflowerCrestMaterials(on: root)
    }

    private static func addMfcBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMfcBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMfcBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softMonkeyflowerCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMfcStems(on root: SCNNode) {
        if root.childNode(withName: "htMfcStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMfcStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softMonkeyflowerCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMfcLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMfcLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMfcLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softMonkeyflowerCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMfcBees(on root: SCNNode) {
        if root.childNode(withName: "htMfcBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMfcBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softMonkeyflowerCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMfcDew(on root: SCNNode) {
        if root.childNode(withName: "htMfcDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMfcDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softMonkeyflowerCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMfcGrass(on root: SCNNode) {
        if root.childNode(withName: "htMfcGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMfcGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softMonkeyflowerCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMfcButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMfcButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMfcButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softMonkeyflowerCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMfcStone(on root: SCNNode) {
        if root.childNode(withName: "htMfcStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMfcStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softMonkeyflowerCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMfcSoil(on root: SCNNode) {
        if root.childNode(withName: "htMfcSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMfcSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMonkeyflowerCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMfcCloth(on root: SCNNode) {
        if root.childNode(withName: "htMfcCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMfcCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMonkeyflowerCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMfcBase(on root: SCNNode) {
        if root.childNode(withName: "htMfcBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMfcBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMonkeyflowerCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMfcShadow(on root: SCNNode) {
        if root.childNode(withName: "htMfcShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMfcShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMonkeyflowerCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMonkeyflowerCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
