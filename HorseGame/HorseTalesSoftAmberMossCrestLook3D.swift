import SceneKit
import UIKit

/// Soft HT SoftAmberMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAmberMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addWyiBlooms(on: root)
        addWyiStems(on: root)
        addWyiLeaves(on: root)
        addWyiBees(on: root)
        addWyiDew(on: root)
        addWyiGrass(on: root)
        addWyiButterfly(on: root)
        addWyiStone(on: root)
        addWyiSoil(on: root)
        addWyiCloth(on: root)
        addWyiBase(on: root)
        addWyiShadow(on: root)
        polishSoftAmberMossCrestMaterials(on: root)
    }

    private static func addWyiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWyiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWyiBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softAmberMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWyiStems(on root: SCNNode) {
        if root.childNode(withName: "htWyiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWyiStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softAmberMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWyiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWyiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWyiLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softAmberMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWyiBees(on root: SCNNode) {
        if root.childNode(withName: "htWyiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWyiBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softAmberMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWyiDew(on root: SCNNode) {
        if root.childNode(withName: "htWyiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWyiDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softAmberMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWyiGrass(on root: SCNNode) {
        if root.childNode(withName: "htWyiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWyiGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softAmberMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWyiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWyiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWyiButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softAmberMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWyiStone(on root: SCNNode) {
        if root.childNode(withName: "htWyiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWyiStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softAmberMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWyiSoil(on root: SCNNode) {
        if root.childNode(withName: "htWyiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWyiSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAmberMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWyiCloth(on root: SCNNode) {
        if root.childNode(withName: "htWyiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWyiCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAmberMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWyiBase(on root: SCNNode) {
        if root.childNode(withName: "htWyiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWyiBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAmberMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWyiShadow(on root: SCNNode) {
        if root.childNode(withName: "htWyiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWyiShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softAmberMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAmberMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
