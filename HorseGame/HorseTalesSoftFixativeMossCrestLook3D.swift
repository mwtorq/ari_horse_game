import SceneKit
import UIKit

/// Soft HT SoftFixativeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFixativeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDkiBlooms(on: root)
        addDkiStems(on: root)
        addDkiLeaves(on: root)
        addDkiBees(on: root)
        addDkiDew(on: root)
        addDkiGrass(on: root)
        addDkiButterfly(on: root)
        addDkiStone(on: root)
        addDkiSoil(on: root)
        addDkiCloth(on: root)
        addDkiBase(on: root)
        addDkiShadow(on: root)
        polishSoftFixativeMossCrestMaterials(on: root)
    }

    private static func addDkiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDkiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDkiBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softFixativeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDkiStems(on root: SCNNode) {
        if root.childNode(withName: "htDkiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDkiStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softFixativeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDkiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDkiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDkiLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softFixativeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDkiBees(on root: SCNNode) {
        if root.childNode(withName: "htDkiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDkiBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softFixativeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDkiDew(on root: SCNNode) {
        if root.childNode(withName: "htDkiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDkiDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softFixativeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDkiGrass(on root: SCNNode) {
        if root.childNode(withName: "htDkiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDkiGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softFixativeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDkiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDkiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDkiButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softFixativeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDkiStone(on root: SCNNode) {
        if root.childNode(withName: "htDkiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDkiStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softFixativeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDkiSoil(on root: SCNNode) {
        if root.childNode(withName: "htDkiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDkiSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFixativeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDkiCloth(on root: SCNNode) {
        if root.childNode(withName: "htDkiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDkiCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFixativeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDkiBase(on root: SCNNode) {
        if root.childNode(withName: "htDkiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDkiBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFixativeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDkiShadow(on root: SCNNode) {
        if root.childNode(withName: "htDkiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDkiShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFixativeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFixativeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
