import SceneKit
import UIKit

/// Soft HT SoftAmmoniteMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAmmoniteMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHeiBlooms(on: root)
        addHeiStems(on: root)
        addHeiLeaves(on: root)
        addHeiBees(on: root)
        addHeiDew(on: root)
        addHeiGrass(on: root)
        addHeiButterfly(on: root)
        addHeiStone(on: root)
        addHeiSoil(on: root)
        addHeiCloth(on: root)
        addHeiBase(on: root)
        addHeiShadow(on: root)
        polishSoftAmmoniteMossCrestMaterials(on: root)
    }

    private static func addHeiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHeiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHeiBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softAmmoniteMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHeiStems(on root: SCNNode) {
        if root.childNode(withName: "htHeiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHeiStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softAmmoniteMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHeiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHeiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHeiLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softAmmoniteMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHeiBees(on root: SCNNode) {
        if root.childNode(withName: "htHeiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHeiBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softAmmoniteMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHeiDew(on root: SCNNode) {
        if root.childNode(withName: "htHeiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHeiDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softAmmoniteMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHeiGrass(on root: SCNNode) {
        if root.childNode(withName: "htHeiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHeiGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softAmmoniteMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHeiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHeiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHeiButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softAmmoniteMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHeiStone(on root: SCNNode) {
        if root.childNode(withName: "htHeiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHeiStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softAmmoniteMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHeiSoil(on root: SCNNode) {
        if root.childNode(withName: "htHeiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHeiSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAmmoniteMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHeiCloth(on root: SCNNode) {
        if root.childNode(withName: "htHeiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHeiCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAmmoniteMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHeiBase(on root: SCNNode) {
        if root.childNode(withName: "htHeiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHeiBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAmmoniteMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHeiShadow(on root: SCNNode) {
        if root.childNode(withName: "htHeiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHeiShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAmmoniteMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAmmoniteMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
