import SceneKit
import UIKit

/// Soft HT SoftWhitneyPunchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWhitneyPunchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEWBBlooms(on: root)
        addEWBStems(on: root)
        addEWBLeaves(on: root)
        addEWBBees(on: root)
        addEWBDew(on: root)
        addEWBGrass(on: root)
        addEWBButterfly(on: root)
        addEWBStone(on: root)
        addEWBSoil(on: root)
        addEWBCloth(on: root)
        addEWBBase(on: root)
        addEWBShadow(on: root)
        polishSoftWhitneyPunchMossCrestMaterials(on: root)
    }

    private static func addEWBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEWBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWBBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softWhitneyPunchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEWBStems(on root: SCNNode) {
        if root.childNode(withName: "htEWBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWBStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softWhitneyPunchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEWBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEWBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWBLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softWhitneyPunchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEWBBees(on root: SCNNode) {
        if root.childNode(withName: "htEWBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWBBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softWhitneyPunchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEWBDew(on root: SCNNode) {
        if root.childNode(withName: "htEWBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWBDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softWhitneyPunchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEWBGrass(on root: SCNNode) {
        if root.childNode(withName: "htEWBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWBGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softWhitneyPunchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEWBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEWBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWBButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softWhitneyPunchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEWBStone(on root: SCNNode) {
        if root.childNode(withName: "htEWBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWBStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softWhitneyPunchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEWBSoil(on root: SCNNode) {
        if root.childNode(withName: "htEWBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWBSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWhitneyPunchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEWBCloth(on root: SCNNode) {
        if root.childNode(withName: "htEWBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWBCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWhitneyPunchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEWBBase(on root: SCNNode) {
        if root.childNode(withName: "htEWBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWBBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWhitneyPunchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEWBShadow(on root: SCNNode) {
        if root.childNode(withName: "htEWBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWBShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWhitneyPunchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWhitneyPunchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
