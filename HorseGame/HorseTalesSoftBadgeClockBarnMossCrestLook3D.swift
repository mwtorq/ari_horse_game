import SceneKit
import UIKit

/// Soft HT SoftBadgeClockBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBadgeClockBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJMWBlooms(on: root)
        addJMWStems(on: root)
        addJMWLeaves(on: root)
        addJMWBees(on: root)
        addJMWDew(on: root)
        addJMWGrass(on: root)
        addJMWButterfly(on: root)
        addJMWStone(on: root)
        addJMWSoil(on: root)
        addJMWCloth(on: root)
        addJMWBase(on: root)
        addJMWShadow(on: root)
        polishSoftBadgeClockBarnMossCrestMaterials(on: root)
    }

    private static func addJMWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJMWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMWBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBadgeClockBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJMWStems(on root: SCNNode) {
        if root.childNode(withName: "htJMWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMWStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBadgeClockBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJMWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJMWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMWLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBadgeClockBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJMWBees(on root: SCNNode) {
        if root.childNode(withName: "htJMWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMWBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBadgeClockBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJMWDew(on root: SCNNode) {
        if root.childNode(withName: "htJMWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMWDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBadgeClockBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJMWGrass(on root: SCNNode) {
        if root.childNode(withName: "htJMWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMWGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBadgeClockBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJMWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJMWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMWButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBadgeClockBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJMWStone(on root: SCNNode) {
        if root.childNode(withName: "htJMWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMWStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBadgeClockBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJMWSoil(on root: SCNNode) {
        if root.childNode(withName: "htJMWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMWSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBadgeClockBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJMWCloth(on root: SCNNode) {
        if root.childNode(withName: "htJMWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMWCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBadgeClockBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJMWBase(on root: SCNNode) {
        if root.childNode(withName: "htJMWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMWBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBadgeClockBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJMWShadow(on root: SCNNode) {
        if root.childNode(withName: "htJMWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMWShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBadgeClockBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBadgeClockBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
