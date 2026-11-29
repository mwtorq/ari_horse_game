import SceneKit
import UIKit

/// Soft HT SoftGrainSwitchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGrainSwitchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGUXBlooms(on: root)
        addGUXStems(on: root)
        addGUXLeaves(on: root)
        addGUXBees(on: root)
        addGUXDew(on: root)
        addGUXGrass(on: root)
        addGUXButterfly(on: root)
        addGUXStone(on: root)
        addGUXSoil(on: root)
        addGUXCloth(on: root)
        addGUXBase(on: root)
        addGUXShadow(on: root)
        polishSoftGrainSwitchMossCrestMaterials(on: root)
    }

    private static func addGUXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGUXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUXBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softGrainSwitchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGUXStems(on root: SCNNode) {
        if root.childNode(withName: "htGUXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUXStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softGrainSwitchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGUXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGUXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUXLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softGrainSwitchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGUXBees(on root: SCNNode) {
        if root.childNode(withName: "htGUXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUXBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softGrainSwitchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGUXDew(on root: SCNNode) {
        if root.childNode(withName: "htGUXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUXDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softGrainSwitchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGUXGrass(on root: SCNNode) {
        if root.childNode(withName: "htGUXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUXGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softGrainSwitchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGUXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGUXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUXButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softGrainSwitchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGUXStone(on root: SCNNode) {
        if root.childNode(withName: "htGUXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUXStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softGrainSwitchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGUXSoil(on root: SCNNode) {
        if root.childNode(withName: "htGUXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUXSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGrainSwitchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGUXCloth(on root: SCNNode) {
        if root.childNode(withName: "htGUXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUXCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGrainSwitchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGUXBase(on root: SCNNode) {
        if root.childNode(withName: "htGUXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUXBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGrainSwitchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGUXShadow(on root: SCNNode) {
        if root.childNode(withName: "htGUXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUXShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGrainSwitchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGrainSwitchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
