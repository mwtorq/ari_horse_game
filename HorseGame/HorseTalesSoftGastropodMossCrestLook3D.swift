import SceneKit
import UIKit

/// Soft HT SoftGastropodMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGastropodMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMeiBlooms(on: root)
        addMeiStems(on: root)
        addMeiLeaves(on: root)
        addMeiBees(on: root)
        addMeiDew(on: root)
        addMeiGrass(on: root)
        addMeiButterfly(on: root)
        addMeiStone(on: root)
        addMeiSoil(on: root)
        addMeiCloth(on: root)
        addMeiBase(on: root)
        addMeiShadow(on: root)
        polishSoftGastropodMossCrestMaterials(on: root)
    }

    private static func addMeiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMeiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMeiBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softGastropodMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMeiStems(on root: SCNNode) {
        if root.childNode(withName: "htMeiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMeiStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softGastropodMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMeiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMeiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMeiLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softGastropodMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMeiBees(on root: SCNNode) {
        if root.childNode(withName: "htMeiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMeiBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softGastropodMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMeiDew(on root: SCNNode) {
        if root.childNode(withName: "htMeiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMeiDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softGastropodMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMeiGrass(on root: SCNNode) {
        if root.childNode(withName: "htMeiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMeiGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softGastropodMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMeiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMeiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMeiButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softGastropodMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMeiStone(on root: SCNNode) {
        if root.childNode(withName: "htMeiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMeiStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softGastropodMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMeiSoil(on root: SCNNode) {
        if root.childNode(withName: "htMeiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMeiSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGastropodMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMeiCloth(on root: SCNNode) {
        if root.childNode(withName: "htMeiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMeiCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGastropodMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMeiBase(on root: SCNNode) {
        if root.childNode(withName: "htMeiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMeiBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGastropodMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMeiShadow(on root: SCNNode) {
        if root.childNode(withName: "htMeiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMeiShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGastropodMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGastropodMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
