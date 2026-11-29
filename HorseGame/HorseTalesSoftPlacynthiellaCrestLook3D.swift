import SceneKit
import UIKit

/// Soft HT SoftPlacynthiellaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPlacynthiellaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEmiBlooms(on: root)
        addEmiStems(on: root)
        addEmiLeaves(on: root)
        addEmiBees(on: root)
        addEmiDew(on: root)
        addEmiGrass(on: root)
        addEmiButterfly(on: root)
        addEmiStone(on: root)
        addEmiSoil(on: root)
        addEmiCloth(on: root)
        addEmiBase(on: root)
        addEmiShadow(on: root)
        polishSoftPlacynthiellaCrestMaterials(on: root)
    }

    private static func addEmiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEmiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEmiBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softPlacynthiellaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEmiStems(on root: SCNNode) {
        if root.childNode(withName: "htEmiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEmiStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softPlacynthiellaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEmiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEmiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEmiLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softPlacynthiellaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEmiBees(on root: SCNNode) {
        if root.childNode(withName: "htEmiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEmiBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softPlacynthiellaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEmiDew(on root: SCNNode) {
        if root.childNode(withName: "htEmiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEmiDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softPlacynthiellaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEmiGrass(on root: SCNNode) {
        if root.childNode(withName: "htEmiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEmiGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softPlacynthiellaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEmiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEmiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEmiButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softPlacynthiellaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEmiStone(on root: SCNNode) {
        if root.childNode(withName: "htEmiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEmiStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softPlacynthiellaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEmiSoil(on root: SCNNode) {
        if root.childNode(withName: "htEmiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEmiSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPlacynthiellaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEmiCloth(on root: SCNNode) {
        if root.childNode(withName: "htEmiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEmiCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPlacynthiellaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEmiBase(on root: SCNNode) {
        if root.childNode(withName: "htEmiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEmiBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPlacynthiellaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEmiShadow(on root: SCNNode) {
        if root.childNode(withName: "htEmiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEmiShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPlacynthiellaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPlacynthiellaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
