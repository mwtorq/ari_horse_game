import SceneKit
import UIKit

/// Soft HT SoftDirinaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDirinaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIviBlooms(on: root)
        addIviStems(on: root)
        addIviLeaves(on: root)
        addIviBees(on: root)
        addIviDew(on: root)
        addIviGrass(on: root)
        addIviButterfly(on: root)
        addIviStone(on: root)
        addIviSoil(on: root)
        addIviCloth(on: root)
        addIviBase(on: root)
        addIviShadow(on: root)
        polishSoftDirinaCrestMaterials(on: root)
    }

    private static func addIviBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIviBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIviBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softDirinaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIviStems(on root: SCNNode) {
        if root.childNode(withName: "htIviStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIviStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softDirinaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIviLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIviLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIviLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softDirinaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIviBees(on root: SCNNode) {
        if root.childNode(withName: "htIviBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIviBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softDirinaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIviDew(on root: SCNNode) {
        if root.childNode(withName: "htIviDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIviDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softDirinaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIviGrass(on root: SCNNode) {
        if root.childNode(withName: "htIviGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIviGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softDirinaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIviButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIviButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIviButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softDirinaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIviStone(on root: SCNNode) {
        if root.childNode(withName: "htIviStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIviStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softDirinaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIviSoil(on root: SCNNode) {
        if root.childNode(withName: "htIviSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIviSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDirinaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIviCloth(on root: SCNNode) {
        if root.childNode(withName: "htIviCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIviCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDirinaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIviBase(on root: SCNNode) {
        if root.childNode(withName: "htIviBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIviBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDirinaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIviShadow(on root: SCNNode) {
        if root.childNode(withName: "htIviShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIviShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDirinaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDirinaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
