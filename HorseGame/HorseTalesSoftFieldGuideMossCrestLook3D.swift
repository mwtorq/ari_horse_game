import SceneKit
import UIKit

/// Soft HT SoftFieldGuideMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFieldGuideMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addRkiBlooms(on: root)
        addRkiStems(on: root)
        addRkiLeaves(on: root)
        addRkiBees(on: root)
        addRkiDew(on: root)
        addRkiGrass(on: root)
        addRkiButterfly(on: root)
        addRkiStone(on: root)
        addRkiSoil(on: root)
        addRkiCloth(on: root)
        addRkiBase(on: root)
        addRkiShadow(on: root)
        polishSoftFieldGuideMossCrestMaterials(on: root)
    }

    private static func addRkiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRkiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRkiBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softFieldGuideMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRkiStems(on root: SCNNode) {
        if root.childNode(withName: "htRkiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRkiStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softFieldGuideMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRkiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRkiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRkiLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softFieldGuideMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRkiBees(on root: SCNNode) {
        if root.childNode(withName: "htRkiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRkiBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softFieldGuideMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRkiDew(on root: SCNNode) {
        if root.childNode(withName: "htRkiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRkiDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softFieldGuideMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRkiGrass(on root: SCNNode) {
        if root.childNode(withName: "htRkiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRkiGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softFieldGuideMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRkiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRkiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRkiButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softFieldGuideMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRkiStone(on root: SCNNode) {
        if root.childNode(withName: "htRkiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRkiStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softFieldGuideMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRkiSoil(on root: SCNNode) {
        if root.childNode(withName: "htRkiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRkiSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFieldGuideMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRkiCloth(on root: SCNNode) {
        if root.childNode(withName: "htRkiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRkiCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFieldGuideMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRkiBase(on root: SCNNode) {
        if root.childNode(withName: "htRkiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRkiBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFieldGuideMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRkiShadow(on root: SCNNode) {
        if root.childNode(withName: "htRkiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRkiShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFieldGuideMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFieldGuideMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
