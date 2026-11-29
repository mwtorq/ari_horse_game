import SceneKit
import UIKit

/// Soft HT SoftRoundPenShadeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRoundPenShadeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHBXBlooms(on: root)
        addHBXStems(on: root)
        addHBXLeaves(on: root)
        addHBXBees(on: root)
        addHBXDew(on: root)
        addHBXGrass(on: root)
        addHBXButterfly(on: root)
        addHBXStone(on: root)
        addHBXSoil(on: root)
        addHBXCloth(on: root)
        addHBXBase(on: root)
        addHBXShadow(on: root)
        polishSoftRoundPenShadeMossCrestMaterials(on: root)
    }

    private static func addHBXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHBXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBXBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softRoundPenShadeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHBXStems(on root: SCNNode) {
        if root.childNode(withName: "htHBXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBXStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softRoundPenShadeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHBXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHBXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBXLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softRoundPenShadeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHBXBees(on root: SCNNode) {
        if root.childNode(withName: "htHBXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBXBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softRoundPenShadeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHBXDew(on root: SCNNode) {
        if root.childNode(withName: "htHBXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBXDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softRoundPenShadeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHBXGrass(on root: SCNNode) {
        if root.childNode(withName: "htHBXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBXGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softRoundPenShadeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHBXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHBXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBXButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softRoundPenShadeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHBXStone(on root: SCNNode) {
        if root.childNode(withName: "htHBXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBXStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softRoundPenShadeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHBXSoil(on root: SCNNode) {
        if root.childNode(withName: "htHBXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBXSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRoundPenShadeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHBXCloth(on root: SCNNode) {
        if root.childNode(withName: "htHBXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBXCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRoundPenShadeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHBXBase(on root: SCNNode) {
        if root.childNode(withName: "htHBXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBXBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRoundPenShadeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHBXShadow(on root: SCNNode) {
        if root.childNode(withName: "htHBXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBXShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRoundPenShadeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRoundPenShadeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
