import SceneKit
import UIKit

/// Soft HT SoftCastMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCastMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addUeiBlooms(on: root)
        addUeiStems(on: root)
        addUeiLeaves(on: root)
        addUeiBees(on: root)
        addUeiDew(on: root)
        addUeiGrass(on: root)
        addUeiButterfly(on: root)
        addUeiStone(on: root)
        addUeiSoil(on: root)
        addUeiCloth(on: root)
        addUeiBase(on: root)
        addUeiShadow(on: root)
        polishSoftCastMossCrestMaterials(on: root)
    }

    private static func addUeiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htUeiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUeiBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softCastMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUeiStems(on root: SCNNode) {
        if root.childNode(withName: "htUeiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUeiStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softCastMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUeiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htUeiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUeiLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softCastMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addUeiBees(on root: SCNNode) {
        if root.childNode(withName: "htUeiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUeiBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softCastMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUeiDew(on root: SCNNode) {
        if root.childNode(withName: "htUeiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUeiDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softCastMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addUeiGrass(on root: SCNNode) {
        if root.childNode(withName: "htUeiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUeiGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softCastMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addUeiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htUeiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUeiButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softCastMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUeiStone(on root: SCNNode) {
        if root.childNode(withName: "htUeiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUeiStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softCastMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUeiSoil(on root: SCNNode) {
        if root.childNode(withName: "htUeiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUeiSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCastMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUeiCloth(on root: SCNNode) {
        if root.childNode(withName: "htUeiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUeiCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCastMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUeiBase(on root: SCNNode) {
        if root.childNode(withName: "htUeiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUeiBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCastMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUeiShadow(on root: SCNNode) {
        if root.childNode(withName: "htUeiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUeiShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCastMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCastMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
