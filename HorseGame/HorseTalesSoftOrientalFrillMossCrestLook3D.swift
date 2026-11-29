import SceneKit
import UIKit

/// Soft HT SoftOrientalFrillMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOrientalFrillMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBPYBlooms(on: root)
        addBPYStems(on: root)
        addBPYLeaves(on: root)
        addBPYBees(on: root)
        addBPYDew(on: root)
        addBPYGrass(on: root)
        addBPYButterfly(on: root)
        addBPYStone(on: root)
        addBPYSoil(on: root)
        addBPYCloth(on: root)
        addBPYBase(on: root)
        addBPYShadow(on: root)
        polishSoftOrientalFrillMossCrestMaterials(on: root)
    }

    private static func addBPYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBPYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPYBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softOrientalFrillMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBPYStems(on root: SCNNode) {
        if root.childNode(withName: "htBPYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPYStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softOrientalFrillMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBPYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBPYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPYLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softOrientalFrillMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBPYBees(on root: SCNNode) {
        if root.childNode(withName: "htBPYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPYBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softOrientalFrillMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBPYDew(on root: SCNNode) {
        if root.childNode(withName: "htBPYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPYDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softOrientalFrillMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBPYGrass(on root: SCNNode) {
        if root.childNode(withName: "htBPYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPYGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softOrientalFrillMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBPYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBPYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPYButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softOrientalFrillMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBPYStone(on root: SCNNode) {
        if root.childNode(withName: "htBPYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPYStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softOrientalFrillMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBPYSoil(on root: SCNNode) {
        if root.childNode(withName: "htBPYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPYSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softOrientalFrillMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBPYCloth(on root: SCNNode) {
        if root.childNode(withName: "htBPYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPYCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softOrientalFrillMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBPYBase(on root: SCNNode) {
        if root.childNode(withName: "htBPYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPYBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softOrientalFrillMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBPYShadow(on root: SCNNode) {
        if root.childNode(withName: "htBPYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPYShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softOrientalFrillMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOrientalFrillMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
