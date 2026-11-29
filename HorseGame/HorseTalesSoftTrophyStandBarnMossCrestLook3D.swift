import SceneKit
import UIKit

/// Soft HT SoftTrophyStandBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrophyStandBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGJBBlooms(on: root)
        addGJBStems(on: root)
        addGJBLeaves(on: root)
        addGJBBees(on: root)
        addGJBDew(on: root)
        addGJBGrass(on: root)
        addGJBButterfly(on: root)
        addGJBStone(on: root)
        addGJBSoil(on: root)
        addGJBCloth(on: root)
        addGJBBase(on: root)
        addGJBShadow(on: root)
        polishSoftTrophyStandBarnMossCrestMaterials(on: root)
    }

    private static func addGJBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGJBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJBBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrophyStandBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGJBStems(on root: SCNNode) {
        if root.childNode(withName: "htGJBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJBStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrophyStandBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGJBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGJBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJBLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrophyStandBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGJBBees(on root: SCNNode) {
        if root.childNode(withName: "htGJBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJBBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrophyStandBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGJBDew(on root: SCNNode) {
        if root.childNode(withName: "htGJBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJBDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrophyStandBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGJBGrass(on root: SCNNode) {
        if root.childNode(withName: "htGJBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJBGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrophyStandBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGJBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGJBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJBButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrophyStandBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGJBStone(on root: SCNNode) {
        if root.childNode(withName: "htGJBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJBStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrophyStandBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGJBSoil(on root: SCNNode) {
        if root.childNode(withName: "htGJBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJBSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTrophyStandBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGJBCloth(on root: SCNNode) {
        if root.childNode(withName: "htGJBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJBCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTrophyStandBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGJBBase(on root: SCNNode) {
        if root.childNode(withName: "htGJBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJBBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTrophyStandBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGJBShadow(on root: SCNNode) {
        if root.childNode(withName: "htGJBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJBShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTrophyStandBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrophyStandBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
