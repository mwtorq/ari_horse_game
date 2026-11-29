import SceneKit
import UIKit

/// Soft HT SoftShellGemMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShellGemMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEyiBlooms(on: root)
        addEyiStems(on: root)
        addEyiLeaves(on: root)
        addEyiBees(on: root)
        addEyiDew(on: root)
        addEyiGrass(on: root)
        addEyiButterfly(on: root)
        addEyiStone(on: root)
        addEyiSoil(on: root)
        addEyiCloth(on: root)
        addEyiBase(on: root)
        addEyiShadow(on: root)
        polishSoftShellGemMossCrestMaterials(on: root)
    }

    private static func addEyiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEyiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEyiBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softShellGemMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEyiStems(on root: SCNNode) {
        if root.childNode(withName: "htEyiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEyiStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softShellGemMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEyiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEyiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEyiLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softShellGemMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEyiBees(on root: SCNNode) {
        if root.childNode(withName: "htEyiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEyiBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softShellGemMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEyiDew(on root: SCNNode) {
        if root.childNode(withName: "htEyiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEyiDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softShellGemMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEyiGrass(on root: SCNNode) {
        if root.childNode(withName: "htEyiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEyiGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softShellGemMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEyiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEyiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEyiButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softShellGemMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEyiStone(on root: SCNNode) {
        if root.childNode(withName: "htEyiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEyiStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softShellGemMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEyiSoil(on root: SCNNode) {
        if root.childNode(withName: "htEyiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEyiSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softShellGemMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEyiCloth(on root: SCNNode) {
        if root.childNode(withName: "htEyiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEyiCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softShellGemMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEyiBase(on root: SCNNode) {
        if root.childNode(withName: "htEyiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEyiBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softShellGemMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEyiShadow(on root: SCNNode) {
        if root.childNode(withName: "htEyiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEyiShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softShellGemMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShellGemMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
