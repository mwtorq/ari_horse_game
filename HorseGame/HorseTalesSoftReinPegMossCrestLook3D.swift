import SceneKit
import UIKit

/// Soft HT SoftReinPegMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftReinPegMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHUXBlooms(on: root)
        addHUXStems(on: root)
        addHUXLeaves(on: root)
        addHUXBees(on: root)
        addHUXDew(on: root)
        addHUXGrass(on: root)
        addHUXButterfly(on: root)
        addHUXStone(on: root)
        addHUXSoil(on: root)
        addHUXCloth(on: root)
        addHUXBase(on: root)
        addHUXShadow(on: root)
        polishSoftReinPegMossCrestMaterials(on: root)
    }

    private static func addHUXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHUXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUXBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softReinPegMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHUXStems(on root: SCNNode) {
        if root.childNode(withName: "htHUXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUXStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softReinPegMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHUXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHUXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUXLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softReinPegMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHUXBees(on root: SCNNode) {
        if root.childNode(withName: "htHUXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUXBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softReinPegMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHUXDew(on root: SCNNode) {
        if root.childNode(withName: "htHUXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUXDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softReinPegMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHUXGrass(on root: SCNNode) {
        if root.childNode(withName: "htHUXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUXGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softReinPegMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHUXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHUXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUXButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softReinPegMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHUXStone(on root: SCNNode) {
        if root.childNode(withName: "htHUXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUXStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softReinPegMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHUXSoil(on root: SCNNode) {
        if root.childNode(withName: "htHUXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUXSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softReinPegMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHUXCloth(on root: SCNNode) {
        if root.childNode(withName: "htHUXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUXCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softReinPegMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHUXBase(on root: SCNNode) {
        if root.childNode(withName: "htHUXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUXBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softReinPegMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHUXShadow(on root: SCNNode) {
        if root.childNode(withName: "htHUXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUXShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softReinPegMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftReinPegMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
