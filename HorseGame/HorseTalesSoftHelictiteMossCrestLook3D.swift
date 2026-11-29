import SceneKit
import UIKit

/// Soft HT SoftHelictiteMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHelictiteMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAtiBlooms(on: root)
        addAtiStems(on: root)
        addAtiLeaves(on: root)
        addAtiBees(on: root)
        addAtiDew(on: root)
        addAtiGrass(on: root)
        addAtiButterfly(on: root)
        addAtiStone(on: root)
        addAtiSoil(on: root)
        addAtiCloth(on: root)
        addAtiBase(on: root)
        addAtiShadow(on: root)
        polishSoftHelictiteMossCrestMaterials(on: root)
    }

    private static func addAtiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAtiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAtiBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softHelictiteMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAtiStems(on root: SCNNode) {
        if root.childNode(withName: "htAtiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAtiStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softHelictiteMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAtiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAtiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAtiLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softHelictiteMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAtiBees(on root: SCNNode) {
        if root.childNode(withName: "htAtiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAtiBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softHelictiteMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAtiDew(on root: SCNNode) {
        if root.childNode(withName: "htAtiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAtiDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softHelictiteMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAtiGrass(on root: SCNNode) {
        if root.childNode(withName: "htAtiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAtiGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softHelictiteMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAtiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAtiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAtiButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softHelictiteMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAtiStone(on root: SCNNode) {
        if root.childNode(withName: "htAtiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAtiStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softHelictiteMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAtiSoil(on root: SCNNode) {
        if root.childNode(withName: "htAtiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAtiSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHelictiteMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAtiCloth(on root: SCNNode) {
        if root.childNode(withName: "htAtiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAtiCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHelictiteMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAtiBase(on root: SCNNode) {
        if root.childNode(withName: "htAtiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAtiBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHelictiteMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAtiShadow(on root: SCNNode) {
        if root.childNode(withName: "htAtiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAtiShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHelictiteMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHelictiteMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
