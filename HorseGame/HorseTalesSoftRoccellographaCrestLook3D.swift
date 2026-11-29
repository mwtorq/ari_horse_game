import SceneKit
import UIKit

/// Soft HT SoftRoccellographaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRoccellographaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMviBlooms(on: root)
        addMviStems(on: root)
        addMviLeaves(on: root)
        addMviBees(on: root)
        addMviDew(on: root)
        addMviGrass(on: root)
        addMviButterfly(on: root)
        addMviStone(on: root)
        addMviSoil(on: root)
        addMviCloth(on: root)
        addMviBase(on: root)
        addMviShadow(on: root)
        polishSoftRoccellographaCrestMaterials(on: root)
    }

    private static func addMviBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMviBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMviBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRoccellographaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMviStems(on root: SCNNode) {
        if root.childNode(withName: "htMviStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMviStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRoccellographaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMviLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMviLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMviLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRoccellographaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMviBees(on root: SCNNode) {
        if root.childNode(withName: "htMviBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMviBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRoccellographaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMviDew(on root: SCNNode) {
        if root.childNode(withName: "htMviDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMviDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRoccellographaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMviGrass(on root: SCNNode) {
        if root.childNode(withName: "htMviGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMviGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRoccellographaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMviButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMviButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMviButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRoccellographaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMviStone(on root: SCNNode) {
        if root.childNode(withName: "htMviStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMviStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRoccellographaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMviSoil(on root: SCNNode) {
        if root.childNode(withName: "htMviSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMviSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRoccellographaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMviCloth(on root: SCNNode) {
        if root.childNode(withName: "htMviCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMviCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRoccellographaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMviBase(on root: SCNNode) {
        if root.childNode(withName: "htMviBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMviBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRoccellographaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMviShadow(on root: SCNNode) {
        if root.childNode(withName: "htMviShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMviShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRoccellographaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRoccellographaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
