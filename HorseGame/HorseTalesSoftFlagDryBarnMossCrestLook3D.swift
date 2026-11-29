import SceneKit
import UIKit

/// Soft HT SoftFlagDryBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlagDryBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIXBBlooms(on: root)
        addIXBStems(on: root)
        addIXBLeaves(on: root)
        addIXBBees(on: root)
        addIXBDew(on: root)
        addIXBGrass(on: root)
        addIXBButterfly(on: root)
        addIXBStone(on: root)
        addIXBSoil(on: root)
        addIXBCloth(on: root)
        addIXBBase(on: root)
        addIXBShadow(on: root)
        polishSoftFlagDryBarnMossCrestMaterials(on: root)
    }

    private static func addIXBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIXBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXBBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlagDryBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIXBStems(on root: SCNNode) {
        if root.childNode(withName: "htIXBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXBStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlagDryBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIXBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIXBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXBLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlagDryBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIXBBees(on root: SCNNode) {
        if root.childNode(withName: "htIXBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXBBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlagDryBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIXBDew(on root: SCNNode) {
        if root.childNode(withName: "htIXBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXBDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlagDryBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIXBGrass(on root: SCNNode) {
        if root.childNode(withName: "htIXBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXBGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlagDryBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIXBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIXBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXBButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlagDryBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIXBStone(on root: SCNNode) {
        if root.childNode(withName: "htIXBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXBStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlagDryBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIXBSoil(on root: SCNNode) {
        if root.childNode(withName: "htIXBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXBSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFlagDryBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIXBCloth(on root: SCNNode) {
        if root.childNode(withName: "htIXBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXBCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFlagDryBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIXBBase(on root: SCNNode) {
        if root.childNode(withName: "htIXBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXBBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFlagDryBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIXBShadow(on root: SCNNode) {
        if root.childNode(withName: "htIXBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXBShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFlagDryBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlagDryBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
