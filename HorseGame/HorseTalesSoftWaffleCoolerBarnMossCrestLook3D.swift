import SceneKit
import UIKit

/// Soft HT SoftWaffleCoolerBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWaffleCoolerBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFGXBlooms(on: root)
        addFGXStems(on: root)
        addFGXLeaves(on: root)
        addFGXBees(on: root)
        addFGXDew(on: root)
        addFGXGrass(on: root)
        addFGXButterfly(on: root)
        addFGXStone(on: root)
        addFGXSoil(on: root)
        addFGXCloth(on: root)
        addFGXBase(on: root)
        addFGXShadow(on: root)
        polishSoftWaffleCoolerBarnMossCrestMaterials(on: root)
    }

    private static func addFGXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFGXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGXBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softWaffleCoolerBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFGXStems(on root: SCNNode) {
        if root.childNode(withName: "htFGXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGXStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softWaffleCoolerBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFGXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFGXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGXLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softWaffleCoolerBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFGXBees(on root: SCNNode) {
        if root.childNode(withName: "htFGXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGXBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softWaffleCoolerBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFGXDew(on root: SCNNode) {
        if root.childNode(withName: "htFGXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGXDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softWaffleCoolerBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFGXGrass(on root: SCNNode) {
        if root.childNode(withName: "htFGXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGXGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softWaffleCoolerBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFGXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFGXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGXButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softWaffleCoolerBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFGXStone(on root: SCNNode) {
        if root.childNode(withName: "htFGXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGXStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softWaffleCoolerBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFGXSoil(on root: SCNNode) {
        if root.childNode(withName: "htFGXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGXSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWaffleCoolerBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFGXCloth(on root: SCNNode) {
        if root.childNode(withName: "htFGXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGXCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWaffleCoolerBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFGXBase(on root: SCNNode) {
        if root.childNode(withName: "htFGXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGXBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWaffleCoolerBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFGXShadow(on root: SCNNode) {
        if root.childNode(withName: "htFGXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGXShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWaffleCoolerBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWaffleCoolerBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
