import SceneKit
import UIKit

/// Soft HT SoftFenbankMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFenbankMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSqiBlooms(on: root)
        addSqiStems(on: root)
        addSqiLeaves(on: root)
        addSqiBees(on: root)
        addSqiDew(on: root)
        addSqiGrass(on: root)
        addSqiButterfly(on: root)
        addSqiStone(on: root)
        addSqiSoil(on: root)
        addSqiCloth(on: root)
        addSqiBase(on: root)
        addSqiShadow(on: root)
        polishSoftFenbankMossCrestMaterials(on: root)
    }

    private static func addSqiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSqiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqiBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softFenbankMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSqiStems(on root: SCNNode) {
        if root.childNode(withName: "htSqiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqiStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softFenbankMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSqiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSqiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqiLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softFenbankMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSqiBees(on root: SCNNode) {
        if root.childNode(withName: "htSqiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqiBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softFenbankMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSqiDew(on root: SCNNode) {
        if root.childNode(withName: "htSqiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqiDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softFenbankMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSqiGrass(on root: SCNNode) {
        if root.childNode(withName: "htSqiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqiGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softFenbankMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSqiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSqiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqiButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softFenbankMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSqiStone(on root: SCNNode) {
        if root.childNode(withName: "htSqiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqiStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softFenbankMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSqiSoil(on root: SCNNode) {
        if root.childNode(withName: "htSqiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqiSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFenbankMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSqiCloth(on root: SCNNode) {
        if root.childNode(withName: "htSqiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqiCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFenbankMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSqiBase(on root: SCNNode) {
        if root.childNode(withName: "htSqiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqiBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFenbankMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSqiShadow(on root: SCNNode) {
        if root.childNode(withName: "htSqiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqiShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFenbankMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFenbankMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
