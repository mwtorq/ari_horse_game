import SceneKit
import UIKit

/// Soft HT SoftMoongDalMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMoongDalMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addACYBlooms(on: root)
        addACYStems(on: root)
        addACYLeaves(on: root)
        addACYBees(on: root)
        addACYDew(on: root)
        addACYGrass(on: root)
        addACYButterfly(on: root)
        addACYStone(on: root)
        addACYSoil(on: root)
        addACYCloth(on: root)
        addACYBase(on: root)
        addACYShadow(on: root)
        polishSoftMoongDalMossCrestMaterials(on: root)
    }

    private static func addACYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htACYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACYBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softMoongDalMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addACYStems(on root: SCNNode) {
        if root.childNode(withName: "htACYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACYStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softMoongDalMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addACYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htACYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACYLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softMoongDalMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addACYBees(on root: SCNNode) {
        if root.childNode(withName: "htACYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACYBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softMoongDalMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addACYDew(on root: SCNNode) {
        if root.childNode(withName: "htACYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACYDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softMoongDalMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addACYGrass(on root: SCNNode) {
        if root.childNode(withName: "htACYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACYGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softMoongDalMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addACYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htACYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACYButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softMoongDalMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addACYStone(on root: SCNNode) {
        if root.childNode(withName: "htACYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACYStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softMoongDalMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addACYSoil(on root: SCNNode) {
        if root.childNode(withName: "htACYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACYSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMoongDalMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addACYCloth(on root: SCNNode) {
        if root.childNode(withName: "htACYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACYCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMoongDalMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addACYBase(on root: SCNNode) {
        if root.childNode(withName: "htACYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACYBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMoongDalMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addACYShadow(on root: SCNNode) {
        if root.childNode(withName: "htACYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACYShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMoongDalMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMoongDalMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
