import SceneKit
import UIKit

/// Soft HT SoftRealgarMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRealgarMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDqiBlooms(on: root)
        addDqiStems(on: root)
        addDqiLeaves(on: root)
        addDqiBees(on: root)
        addDqiDew(on: root)
        addDqiGrass(on: root)
        addDqiButterfly(on: root)
        addDqiStone(on: root)
        addDqiSoil(on: root)
        addDqiCloth(on: root)
        addDqiBase(on: root)
        addDqiShadow(on: root)
        polishSoftRealgarMossCrestMaterials(on: root)
    }

    private static func addDqiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDqiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDqiBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softRealgarMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDqiStems(on root: SCNNode) {
        if root.childNode(withName: "htDqiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDqiStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softRealgarMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDqiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDqiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDqiLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softRealgarMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDqiBees(on root: SCNNode) {
        if root.childNode(withName: "htDqiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDqiBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softRealgarMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDqiDew(on root: SCNNode) {
        if root.childNode(withName: "htDqiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDqiDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softRealgarMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDqiGrass(on root: SCNNode) {
        if root.childNode(withName: "htDqiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDqiGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softRealgarMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDqiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDqiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDqiButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softRealgarMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDqiStone(on root: SCNNode) {
        if root.childNode(withName: "htDqiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDqiStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softRealgarMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDqiSoil(on root: SCNNode) {
        if root.childNode(withName: "htDqiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDqiSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRealgarMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDqiCloth(on root: SCNNode) {
        if root.childNode(withName: "htDqiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDqiCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRealgarMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDqiBase(on root: SCNNode) {
        if root.childNode(withName: "htDqiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDqiBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRealgarMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDqiShadow(on root: SCNNode) {
        if root.childNode(withName: "htDqiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDqiShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRealgarMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRealgarMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
