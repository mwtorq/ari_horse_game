import SceneKit
import UIKit

/// Soft HT SoftRoundPenMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRoundPenMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBweBlooms(on: root)
        addBweStems(on: root)
        addBweLeaves(on: root)
        addBweBees(on: root)
        addBweDew(on: root)
        addBweGrass(on: root)
        addBweButterfly(on: root)
        addBweStone(on: root)
        addBweSoil(on: root)
        addBweCloth(on: root)
        addBweBase(on: root)
        addBweShadow(on: root)
        polishSoftRoundPenMossCrestMaterials(on: root)
    }

    private static func addBweBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBweBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBweBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softRoundPenMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBweStems(on root: SCNNode) {
        if root.childNode(withName: "htBweStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBweStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softRoundPenMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBweLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBweLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBweLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softRoundPenMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBweBees(on root: SCNNode) {
        if root.childNode(withName: "htBweBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBweBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softRoundPenMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBweDew(on root: SCNNode) {
        if root.childNode(withName: "htBweDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBweDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softRoundPenMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBweGrass(on root: SCNNode) {
        if root.childNode(withName: "htBweGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBweGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softRoundPenMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBweButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBweButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBweButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softRoundPenMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBweStone(on root: SCNNode) {
        if root.childNode(withName: "htBweStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBweStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softRoundPenMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBweSoil(on root: SCNNode) {
        if root.childNode(withName: "htBweSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBweSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRoundPenMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBweCloth(on root: SCNNode) {
        if root.childNode(withName: "htBweCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBweCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRoundPenMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBweBase(on root: SCNNode) {
        if root.childNode(withName: "htBweBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBweBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRoundPenMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBweShadow(on root: SCNNode) {
        if root.childNode(withName: "htBweShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBweShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRoundPenMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRoundPenMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
