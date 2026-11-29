import SceneKit
import UIKit

/// Soft HT SoftManureSiloBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftManureSiloBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGYVBlooms(on: root)
        addGYVStems(on: root)
        addGYVLeaves(on: root)
        addGYVBees(on: root)
        addGYVDew(on: root)
        addGYVGrass(on: root)
        addGYVButterfly(on: root)
        addGYVStone(on: root)
        addGYVSoil(on: root)
        addGYVCloth(on: root)
        addGYVBase(on: root)
        addGYVShadow(on: root)
        polishSoftManureSiloBarnMossCrestMaterials(on: root)
    }

    private static func addGYVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGYVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYVBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softManureSiloBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGYVStems(on root: SCNNode) {
        if root.childNode(withName: "htGYVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYVStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softManureSiloBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGYVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGYVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYVLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softManureSiloBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGYVBees(on root: SCNNode) {
        if root.childNode(withName: "htGYVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYVBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softManureSiloBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGYVDew(on root: SCNNode) {
        if root.childNode(withName: "htGYVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYVDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softManureSiloBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGYVGrass(on root: SCNNode) {
        if root.childNode(withName: "htGYVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYVGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softManureSiloBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGYVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGYVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYVButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softManureSiloBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGYVStone(on root: SCNNode) {
        if root.childNode(withName: "htGYVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYVStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softManureSiloBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGYVSoil(on root: SCNNode) {
        if root.childNode(withName: "htGYVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYVSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softManureSiloBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGYVCloth(on root: SCNNode) {
        if root.childNode(withName: "htGYVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYVCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softManureSiloBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGYVBase(on root: SCNNode) {
        if root.childNode(withName: "htGYVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYVBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softManureSiloBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGYVShadow(on root: SCNNode) {
        if root.childNode(withName: "htGYVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGYVShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softManureSiloBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftManureSiloBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
