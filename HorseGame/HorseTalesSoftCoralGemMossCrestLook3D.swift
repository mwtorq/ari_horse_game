import SceneKit
import UIKit

/// Soft HT SoftCoralGemMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCoralGemMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addZyiBlooms(on: root)
        addZyiStems(on: root)
        addZyiLeaves(on: root)
        addZyiBees(on: root)
        addZyiDew(on: root)
        addZyiGrass(on: root)
        addZyiButterfly(on: root)
        addZyiStone(on: root)
        addZyiSoil(on: root)
        addZyiCloth(on: root)
        addZyiBase(on: root)
        addZyiShadow(on: root)
        polishSoftCoralGemMossCrestMaterials(on: root)
    }

    private static func addZyiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htZyiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZyiBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCoralGemMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZyiStems(on root: SCNNode) {
        if root.childNode(withName: "htZyiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZyiStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCoralGemMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZyiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htZyiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZyiLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCoralGemMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addZyiBees(on root: SCNNode) {
        if root.childNode(withName: "htZyiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZyiBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCoralGemMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZyiDew(on root: SCNNode) {
        if root.childNode(withName: "htZyiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZyiDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCoralGemMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addZyiGrass(on root: SCNNode) {
        if root.childNode(withName: "htZyiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZyiGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCoralGemMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addZyiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htZyiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZyiButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCoralGemMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZyiStone(on root: SCNNode) {
        if root.childNode(withName: "htZyiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZyiStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCoralGemMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZyiSoil(on root: SCNNode) {
        if root.childNode(withName: "htZyiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZyiSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCoralGemMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZyiCloth(on root: SCNNode) {
        if root.childNode(withName: "htZyiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZyiCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCoralGemMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZyiBase(on root: SCNNode) {
        if root.childNode(withName: "htZyiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZyiBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCoralGemMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZyiShadow(on root: SCNNode) {
        if root.childNode(withName: "htZyiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZyiShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCoralGemMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCoralGemMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
