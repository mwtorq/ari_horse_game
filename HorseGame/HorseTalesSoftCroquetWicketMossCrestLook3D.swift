import SceneKit
import UIKit

/// Soft HT SoftCroquetWicketMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCroquetWicketMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCeiBlooms(on: root)
        addCeiStems(on: root)
        addCeiLeaves(on: root)
        addCeiBees(on: root)
        addCeiDew(on: root)
        addCeiGrass(on: root)
        addCeiButterfly(on: root)
        addCeiStone(on: root)
        addCeiSoil(on: root)
        addCeiCloth(on: root)
        addCeiBase(on: root)
        addCeiShadow(on: root)
        polishSoftCroquetWicketMossCrestMaterials(on: root)
    }

    private static func addCeiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCeiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCeiBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCroquetWicketMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCeiStems(on root: SCNNode) {
        if root.childNode(withName: "htCeiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCeiStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCroquetWicketMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCeiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCeiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCeiLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCroquetWicketMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCeiBees(on root: SCNNode) {
        if root.childNode(withName: "htCeiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCeiBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCroquetWicketMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCeiDew(on root: SCNNode) {
        if root.childNode(withName: "htCeiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCeiDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCroquetWicketMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCeiGrass(on root: SCNNode) {
        if root.childNode(withName: "htCeiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCeiGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCroquetWicketMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCeiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCeiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCeiButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCroquetWicketMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCeiStone(on root: SCNNode) {
        if root.childNode(withName: "htCeiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCeiStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCroquetWicketMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCeiSoil(on root: SCNNode) {
        if root.childNode(withName: "htCeiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCeiSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCroquetWicketMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCeiCloth(on root: SCNNode) {
        if root.childNode(withName: "htCeiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCeiCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCroquetWicketMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCeiBase(on root: SCNNode) {
        if root.childNode(withName: "htCeiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCeiBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCroquetWicketMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCeiShadow(on root: SCNNode) {
        if root.childNode(withName: "htCeiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCeiShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCroquetWicketMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCroquetWicketMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
