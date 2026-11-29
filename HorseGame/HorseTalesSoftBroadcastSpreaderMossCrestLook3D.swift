import SceneKit
import UIKit

/// Soft HT SoftBroadcastSpreaderMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBroadcastSpreaderMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDPBBlooms(on: root)
        addDPBStems(on: root)
        addDPBLeaves(on: root)
        addDPBBees(on: root)
        addDPBDew(on: root)
        addDPBGrass(on: root)
        addDPBButterfly(on: root)
        addDPBStone(on: root)
        addDPBSoil(on: root)
        addDPBCloth(on: root)
        addDPBBase(on: root)
        addDPBShadow(on: root)
        polishSoftBroadcastSpreaderMossCrestMaterials(on: root)
    }

    private static func addDPBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDPBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPBBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softBroadcastSpreaderMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDPBStems(on root: SCNNode) {
        if root.childNode(withName: "htDPBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPBStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softBroadcastSpreaderMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDPBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDPBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPBLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softBroadcastSpreaderMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDPBBees(on root: SCNNode) {
        if root.childNode(withName: "htDPBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPBBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softBroadcastSpreaderMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDPBDew(on root: SCNNode) {
        if root.childNode(withName: "htDPBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPBDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softBroadcastSpreaderMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDPBGrass(on root: SCNNode) {
        if root.childNode(withName: "htDPBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPBGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softBroadcastSpreaderMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDPBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDPBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPBButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softBroadcastSpreaderMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDPBStone(on root: SCNNode) {
        if root.childNode(withName: "htDPBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPBStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softBroadcastSpreaderMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDPBSoil(on root: SCNNode) {
        if root.childNode(withName: "htDPBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPBSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBroadcastSpreaderMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDPBCloth(on root: SCNNode) {
        if root.childNode(withName: "htDPBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPBCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBroadcastSpreaderMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDPBBase(on root: SCNNode) {
        if root.childNode(withName: "htDPBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPBBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBroadcastSpreaderMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDPBShadow(on root: SCNNode) {
        if root.childNode(withName: "htDPBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPBShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBroadcastSpreaderMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBroadcastSpreaderMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
