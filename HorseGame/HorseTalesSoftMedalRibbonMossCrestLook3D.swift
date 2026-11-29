import SceneKit
import UIKit

/// Soft HT SoftMedalRibbonMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMedalRibbonMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIQXBlooms(on: root)
        addIQXStems(on: root)
        addIQXLeaves(on: root)
        addIQXBees(on: root)
        addIQXDew(on: root)
        addIQXGrass(on: root)
        addIQXButterfly(on: root)
        addIQXStone(on: root)
        addIQXSoil(on: root)
        addIQXCloth(on: root)
        addIQXBase(on: root)
        addIQXShadow(on: root)
        polishSoftMedalRibbonMossCrestMaterials(on: root)
    }

    private static func addIQXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIQXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQXBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softMedalRibbonMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIQXStems(on root: SCNNode) {
        if root.childNode(withName: "htIQXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQXStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softMedalRibbonMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIQXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIQXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQXLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softMedalRibbonMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIQXBees(on root: SCNNode) {
        if root.childNode(withName: "htIQXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQXBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softMedalRibbonMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIQXDew(on root: SCNNode) {
        if root.childNode(withName: "htIQXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQXDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softMedalRibbonMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIQXGrass(on root: SCNNode) {
        if root.childNode(withName: "htIQXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQXGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softMedalRibbonMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIQXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIQXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQXButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softMedalRibbonMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIQXStone(on root: SCNNode) {
        if root.childNode(withName: "htIQXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQXStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softMedalRibbonMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIQXSoil(on root: SCNNode) {
        if root.childNode(withName: "htIQXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQXSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMedalRibbonMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIQXCloth(on root: SCNNode) {
        if root.childNode(withName: "htIQXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQXCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMedalRibbonMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIQXBase(on root: SCNNode) {
        if root.childNode(withName: "htIQXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQXBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMedalRibbonMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIQXShadow(on root: SCNNode) {
        if root.childNode(withName: "htIQXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQXShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMedalRibbonMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMedalRibbonMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
