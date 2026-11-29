import SceneKit
import UIKit

/// Soft HT SoftPentagenellaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPentagenellaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPviBlooms(on: root)
        addPviStems(on: root)
        addPviLeaves(on: root)
        addPviBees(on: root)
        addPviDew(on: root)
        addPviGrass(on: root)
        addPviButterfly(on: root)
        addPviStone(on: root)
        addPviSoil(on: root)
        addPviCloth(on: root)
        addPviBase(on: root)
        addPviShadow(on: root)
        polishSoftPentagenellaCrestMaterials(on: root)
    }

    private static func addPviBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPviBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPviBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softPentagenellaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPviStems(on root: SCNNode) {
        if root.childNode(withName: "htPviStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPviStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softPentagenellaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPviLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPviLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPviLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softPentagenellaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPviBees(on root: SCNNode) {
        if root.childNode(withName: "htPviBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPviBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softPentagenellaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPviDew(on root: SCNNode) {
        if root.childNode(withName: "htPviDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPviDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softPentagenellaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPviGrass(on root: SCNNode) {
        if root.childNode(withName: "htPviGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPviGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softPentagenellaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPviButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPviButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPviButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softPentagenellaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPviStone(on root: SCNNode) {
        if root.childNode(withName: "htPviStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPviStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softPentagenellaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPviSoil(on root: SCNNode) {
        if root.childNode(withName: "htPviSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPviSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPentagenellaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPviCloth(on root: SCNNode) {
        if root.childNode(withName: "htPviCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPviCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPentagenellaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPviBase(on root: SCNNode) {
        if root.childNode(withName: "htPviBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPviBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPentagenellaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPviShadow(on root: SCNNode) {
        if root.childNode(withName: "htPviShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPviShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPentagenellaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPentagenellaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
