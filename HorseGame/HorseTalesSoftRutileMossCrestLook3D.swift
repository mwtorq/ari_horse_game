import SceneKit
import UIKit

/// Soft HT SoftRutileMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRutileMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJqiBlooms(on: root)
        addJqiStems(on: root)
        addJqiLeaves(on: root)
        addJqiBees(on: root)
        addJqiDew(on: root)
        addJqiGrass(on: root)
        addJqiButterfly(on: root)
        addJqiStone(on: root)
        addJqiSoil(on: root)
        addJqiCloth(on: root)
        addJqiBase(on: root)
        addJqiShadow(on: root)
        polishSoftRutileMossCrestMaterials(on: root)
    }

    private static func addJqiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJqiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJqiBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softRutileMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJqiStems(on root: SCNNode) {
        if root.childNode(withName: "htJqiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJqiStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softRutileMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJqiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJqiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJqiLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softRutileMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJqiBees(on root: SCNNode) {
        if root.childNode(withName: "htJqiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJqiBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softRutileMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJqiDew(on root: SCNNode) {
        if root.childNode(withName: "htJqiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJqiDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softRutileMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJqiGrass(on root: SCNNode) {
        if root.childNode(withName: "htJqiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJqiGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softRutileMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJqiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJqiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJqiButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softRutileMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJqiStone(on root: SCNNode) {
        if root.childNode(withName: "htJqiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJqiStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softRutileMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJqiSoil(on root: SCNNode) {
        if root.childNode(withName: "htJqiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJqiSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRutileMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJqiCloth(on root: SCNNode) {
        if root.childNode(withName: "htJqiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJqiCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRutileMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJqiBase(on root: SCNNode) {
        if root.childNode(withName: "htJqiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJqiBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRutileMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJqiShadow(on root: SCNNode) {
        if root.childNode(withName: "htJqiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJqiShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRutileMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRutileMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
