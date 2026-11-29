import SceneKit
import UIKit

/// Soft HT SoftPastelBoxMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPastelBoxMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCkiBlooms(on: root)
        addCkiStems(on: root)
        addCkiLeaves(on: root)
        addCkiBees(on: root)
        addCkiDew(on: root)
        addCkiGrass(on: root)
        addCkiButterfly(on: root)
        addCkiStone(on: root)
        addCkiSoil(on: root)
        addCkiCloth(on: root)
        addCkiBase(on: root)
        addCkiShadow(on: root)
        polishSoftPastelBoxMossCrestMaterials(on: root)
    }

    private static func addCkiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCkiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCkiBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softPastelBoxMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCkiStems(on root: SCNNode) {
        if root.childNode(withName: "htCkiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCkiStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softPastelBoxMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCkiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCkiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCkiLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softPastelBoxMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCkiBees(on root: SCNNode) {
        if root.childNode(withName: "htCkiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCkiBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softPastelBoxMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCkiDew(on root: SCNNode) {
        if root.childNode(withName: "htCkiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCkiDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softPastelBoxMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCkiGrass(on root: SCNNode) {
        if root.childNode(withName: "htCkiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCkiGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softPastelBoxMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCkiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCkiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCkiButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softPastelBoxMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCkiStone(on root: SCNNode) {
        if root.childNode(withName: "htCkiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCkiStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softPastelBoxMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCkiSoil(on root: SCNNode) {
        if root.childNode(withName: "htCkiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCkiSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPastelBoxMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCkiCloth(on root: SCNNode) {
        if root.childNode(withName: "htCkiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCkiCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPastelBoxMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCkiBase(on root: SCNNode) {
        if root.childNode(withName: "htCkiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCkiBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPastelBoxMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCkiShadow(on root: SCNNode) {
        if root.childNode(withName: "htCkiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCkiShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPastelBoxMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPastelBoxMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
