import SceneKit
import UIKit

/// Soft HT SoftLagoonMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLagoonMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIciBlooms(on: root)
        addIciStems(on: root)
        addIciLeaves(on: root)
        addIciBees(on: root)
        addIciDew(on: root)
        addIciGrass(on: root)
        addIciButterfly(on: root)
        addIciStone(on: root)
        addIciSoil(on: root)
        addIciCloth(on: root)
        addIciBase(on: root)
        addIciShadow(on: root)
        polishSoftLagoonMossCrestMaterials(on: root)
    }

    private static func addIciBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIciBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIciBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softLagoonMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIciStems(on root: SCNNode) {
        if root.childNode(withName: "htIciStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIciStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softLagoonMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIciLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIciLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIciLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softLagoonMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIciBees(on root: SCNNode) {
        if root.childNode(withName: "htIciBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIciBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softLagoonMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIciDew(on root: SCNNode) {
        if root.childNode(withName: "htIciDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIciDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softLagoonMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIciGrass(on root: SCNNode) {
        if root.childNode(withName: "htIciGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIciGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softLagoonMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIciButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIciButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIciButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softLagoonMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIciStone(on root: SCNNode) {
        if root.childNode(withName: "htIciStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIciStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softLagoonMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIciSoil(on root: SCNNode) {
        if root.childNode(withName: "htIciSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIciSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLagoonMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIciCloth(on root: SCNNode) {
        if root.childNode(withName: "htIciCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIciCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLagoonMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIciBase(on root: SCNNode) {
        if root.childNode(withName: "htIciBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIciBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLagoonMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIciShadow(on root: SCNNode) {
        if root.childNode(withName: "htIciShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIciShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLagoonMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLagoonMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
