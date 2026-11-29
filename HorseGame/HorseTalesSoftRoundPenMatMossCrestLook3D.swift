import SceneKit
import UIKit

/// Soft HT SoftRoundPenMatMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRoundPenMatMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHCNBlooms(on: root)
        addHCNStems(on: root)
        addHCNLeaves(on: root)
        addHCNBees(on: root)
        addHCNDew(on: root)
        addHCNGrass(on: root)
        addHCNButterfly(on: root)
        addHCNStone(on: root)
        addHCNSoil(on: root)
        addHCNCloth(on: root)
        addHCNBase(on: root)
        addHCNShadow(on: root)
        polishSoftRoundPenMatMossCrestMaterials(on: root)
    }

    private static func addHCNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHCNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCNBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softRoundPenMatMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHCNStems(on root: SCNNode) {
        if root.childNode(withName: "htHCNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCNStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softRoundPenMatMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHCNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHCNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCNLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softRoundPenMatMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHCNBees(on root: SCNNode) {
        if root.childNode(withName: "htHCNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCNBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softRoundPenMatMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHCNDew(on root: SCNNode) {
        if root.childNode(withName: "htHCNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCNDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softRoundPenMatMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHCNGrass(on root: SCNNode) {
        if root.childNode(withName: "htHCNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCNGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softRoundPenMatMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHCNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHCNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCNButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softRoundPenMatMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHCNStone(on root: SCNNode) {
        if root.childNode(withName: "htHCNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCNStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softRoundPenMatMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHCNSoil(on root: SCNNode) {
        if root.childNode(withName: "htHCNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCNSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRoundPenMatMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHCNCloth(on root: SCNNode) {
        if root.childNode(withName: "htHCNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCNCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRoundPenMatMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHCNBase(on root: SCNNode) {
        if root.childNode(withName: "htHCNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCNBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRoundPenMatMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHCNShadow(on root: SCNNode) {
        if root.childNode(withName: "htHCNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCNShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRoundPenMatMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRoundPenMatMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
