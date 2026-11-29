import SceneKit
import UIKit

/// Soft HT SoftManureCompostMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftManureCompostMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGXVBlooms(on: root)
        addGXVStems(on: root)
        addGXVLeaves(on: root)
        addGXVBees(on: root)
        addGXVDew(on: root)
        addGXVGrass(on: root)
        addGXVButterfly(on: root)
        addGXVStone(on: root)
        addGXVSoil(on: root)
        addGXVCloth(on: root)
        addGXVBase(on: root)
        addGXVShadow(on: root)
        polishSoftManureCompostMossCrestMaterials(on: root)
    }

    private static func addGXVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGXVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXVBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softManureCompostMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGXVStems(on root: SCNNode) {
        if root.childNode(withName: "htGXVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXVStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softManureCompostMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGXVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGXVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXVLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softManureCompostMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGXVBees(on root: SCNNode) {
        if root.childNode(withName: "htGXVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXVBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softManureCompostMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGXVDew(on root: SCNNode) {
        if root.childNode(withName: "htGXVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXVDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softManureCompostMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGXVGrass(on root: SCNNode) {
        if root.childNode(withName: "htGXVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXVGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softManureCompostMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGXVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGXVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXVButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softManureCompostMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGXVStone(on root: SCNNode) {
        if root.childNode(withName: "htGXVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXVStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softManureCompostMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGXVSoil(on root: SCNNode) {
        if root.childNode(withName: "htGXVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXVSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softManureCompostMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGXVCloth(on root: SCNNode) {
        if root.childNode(withName: "htGXVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXVCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softManureCompostMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGXVBase(on root: SCNNode) {
        if root.childNode(withName: "htGXVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXVBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softManureCompostMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGXVShadow(on root: SCNNode) {
        if root.childNode(withName: "htGXVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXVShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softManureCompostMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftManureCompostMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
