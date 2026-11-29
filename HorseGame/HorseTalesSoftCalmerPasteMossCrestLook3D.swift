import SceneKit
import UIKit

/// Soft HT SoftCalmerPasteMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCalmerPasteMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBTCBlooms(on: root)
        addBTCStems(on: root)
        addBTCLeaves(on: root)
        addBTCBees(on: root)
        addBTCDew(on: root)
        addBTCGrass(on: root)
        addBTCButterfly(on: root)
        addBTCStone(on: root)
        addBTCSoil(on: root)
        addBTCCloth(on: root)
        addBTCBase(on: root)
        addBTCShadow(on: root)
        polishSoftCalmerPasteMossCrestMaterials(on: root)
    }

    private static func addBTCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBTCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTCBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softCalmerPasteMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBTCStems(on root: SCNNode) {
        if root.childNode(withName: "htBTCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTCStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softCalmerPasteMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBTCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBTCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTCLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softCalmerPasteMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBTCBees(on root: SCNNode) {
        if root.childNode(withName: "htBTCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTCBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softCalmerPasteMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBTCDew(on root: SCNNode) {
        if root.childNode(withName: "htBTCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTCDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softCalmerPasteMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBTCGrass(on root: SCNNode) {
        if root.childNode(withName: "htBTCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTCGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softCalmerPasteMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBTCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBTCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTCButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softCalmerPasteMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBTCStone(on root: SCNNode) {
        if root.childNode(withName: "htBTCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTCStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softCalmerPasteMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBTCSoil(on root: SCNNode) {
        if root.childNode(withName: "htBTCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTCSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCalmerPasteMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBTCCloth(on root: SCNNode) {
        if root.childNode(withName: "htBTCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTCCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCalmerPasteMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBTCBase(on root: SCNNode) {
        if root.childNode(withName: "htBTCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTCBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCalmerPasteMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBTCShadow(on root: SCNNode) {
        if root.childNode(withName: "htBTCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTCShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCalmerPasteMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCalmerPasteMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
