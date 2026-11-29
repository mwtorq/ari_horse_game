import SceneKit
import UIKit

/// Soft HT SoftJockeyWhipBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJockeyWhipBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGKWBlooms(on: root)
        addGKWStems(on: root)
        addGKWLeaves(on: root)
        addGKWBees(on: root)
        addGKWDew(on: root)
        addGKWGrass(on: root)
        addGKWButterfly(on: root)
        addGKWStone(on: root)
        addGKWSoil(on: root)
        addGKWCloth(on: root)
        addGKWBase(on: root)
        addGKWShadow(on: root)
        polishSoftJockeyWhipBarnMossCrestMaterials(on: root)
    }

    private static func addGKWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGKWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKWBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softJockeyWhipBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGKWStems(on root: SCNNode) {
        if root.childNode(withName: "htGKWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKWStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softJockeyWhipBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGKWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGKWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKWLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softJockeyWhipBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGKWBees(on root: SCNNode) {
        if root.childNode(withName: "htGKWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKWBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softJockeyWhipBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGKWDew(on root: SCNNode) {
        if root.childNode(withName: "htGKWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKWDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softJockeyWhipBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGKWGrass(on root: SCNNode) {
        if root.childNode(withName: "htGKWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKWGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softJockeyWhipBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGKWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGKWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKWButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softJockeyWhipBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGKWStone(on root: SCNNode) {
        if root.childNode(withName: "htGKWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKWStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softJockeyWhipBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGKWSoil(on root: SCNNode) {
        if root.childNode(withName: "htGKWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKWSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softJockeyWhipBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGKWCloth(on root: SCNNode) {
        if root.childNode(withName: "htGKWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKWCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softJockeyWhipBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGKWBase(on root: SCNNode) {
        if root.childNode(withName: "htGKWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKWBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softJockeyWhipBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGKWShadow(on root: SCNNode) {
        if root.childNode(withName: "htGKWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKWShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softJockeyWhipBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJockeyWhipBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
