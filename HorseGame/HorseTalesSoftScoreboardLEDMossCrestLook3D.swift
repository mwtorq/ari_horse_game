import SceneKit
import UIKit

/// Soft HT SoftScoreboardLEDMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScoreboardLEDMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGIVBlooms(on: root)
        addGIVStems(on: root)
        addGIVLeaves(on: root)
        addGIVBees(on: root)
        addGIVDew(on: root)
        addGIVGrass(on: root)
        addGIVButterfly(on: root)
        addGIVStone(on: root)
        addGIVSoil(on: root)
        addGIVCloth(on: root)
        addGIVBase(on: root)
        addGIVShadow(on: root)
        polishSoftScoreboardLEDMossCrestMaterials(on: root)
    }

    private static func addGIVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGIVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIVBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softScoreboardLEDMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGIVStems(on root: SCNNode) {
        if root.childNode(withName: "htGIVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIVStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softScoreboardLEDMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGIVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGIVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIVLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softScoreboardLEDMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGIVBees(on root: SCNNode) {
        if root.childNode(withName: "htGIVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIVBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softScoreboardLEDMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGIVDew(on root: SCNNode) {
        if root.childNode(withName: "htGIVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIVDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softScoreboardLEDMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGIVGrass(on root: SCNNode) {
        if root.childNode(withName: "htGIVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIVGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softScoreboardLEDMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGIVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGIVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIVButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softScoreboardLEDMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGIVStone(on root: SCNNode) {
        if root.childNode(withName: "htGIVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIVStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softScoreboardLEDMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGIVSoil(on root: SCNNode) {
        if root.childNode(withName: "htGIVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIVSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softScoreboardLEDMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGIVCloth(on root: SCNNode) {
        if root.childNode(withName: "htGIVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIVCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softScoreboardLEDMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGIVBase(on root: SCNNode) {
        if root.childNode(withName: "htGIVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIVBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softScoreboardLEDMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGIVShadow(on root: SCNNode) {
        if root.childNode(withName: "htGIVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIVShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softScoreboardLEDMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScoreboardLEDMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
