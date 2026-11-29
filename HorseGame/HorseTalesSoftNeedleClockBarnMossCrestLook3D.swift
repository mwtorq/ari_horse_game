import SceneKit
import UIKit

/// Soft HT SoftNeedleClockBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNeedleClockBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKCWBlooms(on: root)
        addKCWStems(on: root)
        addKCWLeaves(on: root)
        addKCWBees(on: root)
        addKCWDew(on: root)
        addKCWGrass(on: root)
        addKCWButterfly(on: root)
        addKCWStone(on: root)
        addKCWSoil(on: root)
        addKCWCloth(on: root)
        addKCWBase(on: root)
        addKCWShadow(on: root)
        polishSoftNeedleClockBarnMossCrestMaterials(on: root)
    }

    private static func addKCWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKCWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCWBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softNeedleClockBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKCWStems(on root: SCNNode) {
        if root.childNode(withName: "htKCWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCWStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softNeedleClockBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKCWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKCWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCWLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softNeedleClockBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKCWBees(on root: SCNNode) {
        if root.childNode(withName: "htKCWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCWBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softNeedleClockBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKCWDew(on root: SCNNode) {
        if root.childNode(withName: "htKCWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCWDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softNeedleClockBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKCWGrass(on root: SCNNode) {
        if root.childNode(withName: "htKCWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCWGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softNeedleClockBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKCWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKCWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCWButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softNeedleClockBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKCWStone(on root: SCNNode) {
        if root.childNode(withName: "htKCWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCWStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softNeedleClockBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKCWSoil(on root: SCNNode) {
        if root.childNode(withName: "htKCWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCWSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softNeedleClockBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKCWCloth(on root: SCNNode) {
        if root.childNode(withName: "htKCWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCWCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softNeedleClockBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKCWBase(on root: SCNNode) {
        if root.childNode(withName: "htKCWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCWBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softNeedleClockBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKCWShadow(on root: SCNNode) {
        if root.childNode(withName: "htKCWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCWShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softNeedleClockBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNeedleClockBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
