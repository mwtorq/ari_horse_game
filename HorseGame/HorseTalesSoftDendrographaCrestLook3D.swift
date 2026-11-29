import SceneKit
import UIKit

/// Soft HT SoftDendrographaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDendrographaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJviBlooms(on: root)
        addJviStems(on: root)
        addJviLeaves(on: root)
        addJviBees(on: root)
        addJviDew(on: root)
        addJviGrass(on: root)
        addJviButterfly(on: root)
        addJviStone(on: root)
        addJviSoil(on: root)
        addJviCloth(on: root)
        addJviBase(on: root)
        addJviShadow(on: root)
        polishSoftDendrographaCrestMaterials(on: root)
    }

    private static func addJviBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJviBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJviBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softDendrographaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJviStems(on root: SCNNode) {
        if root.childNode(withName: "htJviStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJviStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softDendrographaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJviLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJviLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJviLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softDendrographaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJviBees(on root: SCNNode) {
        if root.childNode(withName: "htJviBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJviBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softDendrographaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJviDew(on root: SCNNode) {
        if root.childNode(withName: "htJviDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJviDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softDendrographaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJviGrass(on root: SCNNode) {
        if root.childNode(withName: "htJviGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJviGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softDendrographaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJviButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJviButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJviButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softDendrographaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJviStone(on root: SCNNode) {
        if root.childNode(withName: "htJviStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJviStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softDendrographaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJviSoil(on root: SCNNode) {
        if root.childNode(withName: "htJviSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJviSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softDendrographaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJviCloth(on root: SCNNode) {
        if root.childNode(withName: "htJviCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJviCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softDendrographaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJviBase(on root: SCNNode) {
        if root.childNode(withName: "htJviBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJviBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softDendrographaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJviShadow(on root: SCNNode) {
        if root.childNode(withName: "htJviShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJviShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softDendrographaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDendrographaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
