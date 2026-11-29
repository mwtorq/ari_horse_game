import SceneKit
import UIKit

/// Soft HT SoftFuelBottleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFuelBottleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTqiBlooms(on: root)
        addTqiStems(on: root)
        addTqiLeaves(on: root)
        addTqiBees(on: root)
        addTqiDew(on: root)
        addTqiGrass(on: root)
        addTqiButterfly(on: root)
        addTqiStone(on: root)
        addTqiSoil(on: root)
        addTqiCloth(on: root)
        addTqiBase(on: root)
        addTqiShadow(on: root)
        polishSoftFuelBottleMossCrestMaterials(on: root)
    }

    private static func addTqiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTqiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTqiBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softFuelBottleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTqiStems(on root: SCNNode) {
        if root.childNode(withName: "htTqiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTqiStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softFuelBottleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTqiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTqiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTqiLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softFuelBottleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTqiBees(on root: SCNNode) {
        if root.childNode(withName: "htTqiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTqiBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softFuelBottleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTqiDew(on root: SCNNode) {
        if root.childNode(withName: "htTqiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTqiDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softFuelBottleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTqiGrass(on root: SCNNode) {
        if root.childNode(withName: "htTqiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTqiGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softFuelBottleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTqiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTqiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTqiButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softFuelBottleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTqiStone(on root: SCNNode) {
        if root.childNode(withName: "htTqiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTqiStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softFuelBottleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTqiSoil(on root: SCNNode) {
        if root.childNode(withName: "htTqiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTqiSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFuelBottleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTqiCloth(on root: SCNNode) {
        if root.childNode(withName: "htTqiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTqiCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFuelBottleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTqiBase(on root: SCNNode) {
        if root.childNode(withName: "htTqiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTqiBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFuelBottleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTqiShadow(on root: SCNNode) {
        if root.childNode(withName: "htTqiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTqiShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFuelBottleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFuelBottleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
