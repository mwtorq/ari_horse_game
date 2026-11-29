import SceneKit
import UIKit

/// Soft HT SoftWaterBypassBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWaterBypassBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGXPBlooms(on: root)
        addGXPStems(on: root)
        addGXPLeaves(on: root)
        addGXPBees(on: root)
        addGXPDew(on: root)
        addGXPGrass(on: root)
        addGXPButterfly(on: root)
        addGXPStone(on: root)
        addGXPSoil(on: root)
        addGXPCloth(on: root)
        addGXPBase(on: root)
        addGXPShadow(on: root)
        polishSoftWaterBypassBarnMossCrestMaterials(on: root)
    }

    private static func addGXPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGXPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXPBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softWaterBypassBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGXPStems(on root: SCNNode) {
        if root.childNode(withName: "htGXPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXPStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softWaterBypassBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGXPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGXPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXPLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softWaterBypassBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGXPBees(on root: SCNNode) {
        if root.childNode(withName: "htGXPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXPBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softWaterBypassBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGXPDew(on root: SCNNode) {
        if root.childNode(withName: "htGXPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXPDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softWaterBypassBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGXPGrass(on root: SCNNode) {
        if root.childNode(withName: "htGXPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXPGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softWaterBypassBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGXPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGXPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXPButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softWaterBypassBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGXPStone(on root: SCNNode) {
        if root.childNode(withName: "htGXPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXPStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softWaterBypassBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGXPSoil(on root: SCNNode) {
        if root.childNode(withName: "htGXPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXPSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWaterBypassBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGXPCloth(on root: SCNNode) {
        if root.childNode(withName: "htGXPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXPCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWaterBypassBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGXPBase(on root: SCNNode) {
        if root.childNode(withName: "htGXPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXPBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWaterBypassBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGXPShadow(on root: SCNNode) {
        if root.childNode(withName: "htGXPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXPShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWaterBypassBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWaterBypassBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
