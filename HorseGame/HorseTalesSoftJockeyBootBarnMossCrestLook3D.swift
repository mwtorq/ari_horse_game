import SceneKit
import UIKit

/// Soft HT SoftJockeyBootBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJockeyBootBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGKVBlooms(on: root)
        addGKVStems(on: root)
        addGKVLeaves(on: root)
        addGKVBees(on: root)
        addGKVDew(on: root)
        addGKVGrass(on: root)
        addGKVButterfly(on: root)
        addGKVStone(on: root)
        addGKVSoil(on: root)
        addGKVCloth(on: root)
        addGKVBase(on: root)
        addGKVShadow(on: root)
        polishSoftJockeyBootBarnMossCrestMaterials(on: root)
    }

    private static func addGKVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGKVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKVBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softJockeyBootBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGKVStems(on root: SCNNode) {
        if root.childNode(withName: "htGKVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKVStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softJockeyBootBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGKVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGKVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKVLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softJockeyBootBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGKVBees(on root: SCNNode) {
        if root.childNode(withName: "htGKVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKVBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softJockeyBootBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGKVDew(on root: SCNNode) {
        if root.childNode(withName: "htGKVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKVDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softJockeyBootBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGKVGrass(on root: SCNNode) {
        if root.childNode(withName: "htGKVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKVGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softJockeyBootBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGKVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGKVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKVButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softJockeyBootBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGKVStone(on root: SCNNode) {
        if root.childNode(withName: "htGKVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKVStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softJockeyBootBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGKVSoil(on root: SCNNode) {
        if root.childNode(withName: "htGKVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKVSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softJockeyBootBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGKVCloth(on root: SCNNode) {
        if root.childNode(withName: "htGKVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKVCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softJockeyBootBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGKVBase(on root: SCNNode) {
        if root.childNode(withName: "htGKVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKVBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softJockeyBootBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGKVShadow(on root: SCNNode) {
        if root.childNode(withName: "htGKVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKVShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softJockeyBootBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJockeyBootBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
