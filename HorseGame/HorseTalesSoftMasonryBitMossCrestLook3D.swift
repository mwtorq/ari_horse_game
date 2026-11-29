import SceneKit
import UIKit

/// Soft HT SoftMasonryBitMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMasonryBitMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDDVBlooms(on: root)
        addDDVStems(on: root)
        addDDVLeaves(on: root)
        addDDVBees(on: root)
        addDDVDew(on: root)
        addDDVGrass(on: root)
        addDDVButterfly(on: root)
        addDDVStone(on: root)
        addDDVSoil(on: root)
        addDDVCloth(on: root)
        addDDVBase(on: root)
        addDDVShadow(on: root)
        polishSoftMasonryBitMossCrestMaterials(on: root)
    }

    private static func addDDVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDDVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDVBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softMasonryBitMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDDVStems(on root: SCNNode) {
        if root.childNode(withName: "htDDVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDVStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softMasonryBitMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDDVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDDVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDVLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softMasonryBitMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDDVBees(on root: SCNNode) {
        if root.childNode(withName: "htDDVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDVBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softMasonryBitMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDDVDew(on root: SCNNode) {
        if root.childNode(withName: "htDDVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDVDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softMasonryBitMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDDVGrass(on root: SCNNode) {
        if root.childNode(withName: "htDDVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDVGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softMasonryBitMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDDVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDDVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDVButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softMasonryBitMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDDVStone(on root: SCNNode) {
        if root.childNode(withName: "htDDVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDVStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softMasonryBitMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDDVSoil(on root: SCNNode) {
        if root.childNode(withName: "htDDVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDVSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMasonryBitMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDDVCloth(on root: SCNNode) {
        if root.childNode(withName: "htDDVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDVCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMasonryBitMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDDVBase(on root: SCNNode) {
        if root.childNode(withName: "htDDVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDVBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMasonryBitMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDDVShadow(on root: SCNNode) {
        if root.childNode(withName: "htDDVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDVShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMasonryBitMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMasonryBitMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
