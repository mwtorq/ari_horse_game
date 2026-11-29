import SceneKit
import UIKit

/// Soft HT SoftHalterBreakMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHalterBreakMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHSNBlooms(on: root)
        addHSNStems(on: root)
        addHSNLeaves(on: root)
        addHSNBees(on: root)
        addHSNDew(on: root)
        addHSNGrass(on: root)
        addHSNButterfly(on: root)
        addHSNStone(on: root)
        addHSNSoil(on: root)
        addHSNCloth(on: root)
        addHSNBase(on: root)
        addHSNShadow(on: root)
        polishSoftHalterBreakMossCrestMaterials(on: root)
    }

    private static func addHSNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHSNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSNBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softHalterBreakMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHSNStems(on root: SCNNode) {
        if root.childNode(withName: "htHSNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSNStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softHalterBreakMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHSNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHSNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSNLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softHalterBreakMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHSNBees(on root: SCNNode) {
        if root.childNode(withName: "htHSNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSNBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softHalterBreakMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHSNDew(on root: SCNNode) {
        if root.childNode(withName: "htHSNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSNDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softHalterBreakMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHSNGrass(on root: SCNNode) {
        if root.childNode(withName: "htHSNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSNGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softHalterBreakMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHSNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHSNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSNButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softHalterBreakMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHSNStone(on root: SCNNode) {
        if root.childNode(withName: "htHSNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSNStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softHalterBreakMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHSNSoil(on root: SCNNode) {
        if root.childNode(withName: "htHSNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSNSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHalterBreakMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHSNCloth(on root: SCNNode) {
        if root.childNode(withName: "htHSNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSNCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHalterBreakMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHSNBase(on root: SCNNode) {
        if root.childNode(withName: "htHSNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSNBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHalterBreakMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHSNShadow(on root: SCNNode) {
        if root.childNode(withName: "htHSNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSNShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHalterBreakMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHalterBreakMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
