import SceneKit
import UIKit

/// Soft HT SoftRoundPenMountMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRoundPenMountMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHBZBlooms(on: root)
        addHBZStems(on: root)
        addHBZLeaves(on: root)
        addHBZBees(on: root)
        addHBZDew(on: root)
        addHBZGrass(on: root)
        addHBZButterfly(on: root)
        addHBZStone(on: root)
        addHBZSoil(on: root)
        addHBZCloth(on: root)
        addHBZBase(on: root)
        addHBZShadow(on: root)
        polishSoftRoundPenMountMossCrestMaterials(on: root)
    }

    private static func addHBZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHBZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBZBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softRoundPenMountMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHBZStems(on root: SCNNode) {
        if root.childNode(withName: "htHBZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBZStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softRoundPenMountMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHBZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHBZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBZLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softRoundPenMountMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHBZBees(on root: SCNNode) {
        if root.childNode(withName: "htHBZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBZBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softRoundPenMountMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHBZDew(on root: SCNNode) {
        if root.childNode(withName: "htHBZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBZDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softRoundPenMountMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHBZGrass(on root: SCNNode) {
        if root.childNode(withName: "htHBZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBZGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softRoundPenMountMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHBZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHBZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBZButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softRoundPenMountMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHBZStone(on root: SCNNode) {
        if root.childNode(withName: "htHBZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBZStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softRoundPenMountMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHBZSoil(on root: SCNNode) {
        if root.childNode(withName: "htHBZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBZSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRoundPenMountMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHBZCloth(on root: SCNNode) {
        if root.childNode(withName: "htHBZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBZCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRoundPenMountMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHBZBase(on root: SCNNode) {
        if root.childNode(withName: "htHBZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBZBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRoundPenMountMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHBZShadow(on root: SCNNode) {
        if root.childNode(withName: "htHBZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHBZShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRoundPenMountMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRoundPenMountMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
