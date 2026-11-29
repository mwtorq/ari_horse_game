import SceneKit
import UIKit

/// Soft HT SoftRoundPenHingeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRoundPenHingeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHBNBlooms(on: root)
        addHBNStems(on: root)
        addHBNLeaves(on: root)
        addHBNBees(on: root)
        addHBNDew(on: root)
        addHBNGrass(on: root)
        addHBNButterfly(on: root)
        addHBNStone(on: root)
        addHBNSoil(on: root)
        addHBNCloth(on: root)
        addHBNBase(on: root)
        addHBNShadow(on: root)
        polishSoftRoundPenHingeMossCrestMaterials(on: root)
    }

    private static func addHBNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHBNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBNBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softRoundPenHingeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHBNStems(on root: SCNNode) {
        if root.childNode(withName: "htHBNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBNStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softRoundPenHingeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHBNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHBNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBNLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softRoundPenHingeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHBNBees(on root: SCNNode) {
        if root.childNode(withName: "htHBNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBNBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softRoundPenHingeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHBNDew(on root: SCNNode) {
        if root.childNode(withName: "htHBNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBNDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softRoundPenHingeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHBNGrass(on root: SCNNode) {
        if root.childNode(withName: "htHBNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBNGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softRoundPenHingeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHBNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHBNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBNButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softRoundPenHingeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHBNStone(on root: SCNNode) {
        if root.childNode(withName: "htHBNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBNStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softRoundPenHingeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHBNSoil(on root: SCNNode) {
        if root.childNode(withName: "htHBNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBNSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRoundPenHingeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHBNCloth(on root: SCNNode) {
        if root.childNode(withName: "htHBNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBNCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRoundPenHingeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHBNBase(on root: SCNNode) {
        if root.childNode(withName: "htHBNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBNBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRoundPenHingeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHBNShadow(on root: SCNNode) {
        if root.childNode(withName: "htHBNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBNShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRoundPenHingeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRoundPenHingeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
