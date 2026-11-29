import SceneKit
import UIKit

/// Soft HT SoftCombeaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCombeaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addRviBlooms(on: root)
        addRviStems(on: root)
        addRviLeaves(on: root)
        addRviBees(on: root)
        addRviDew(on: root)
        addRviGrass(on: root)
        addRviButterfly(on: root)
        addRviStone(on: root)
        addRviSoil(on: root)
        addRviCloth(on: root)
        addRviBase(on: root)
        addRviShadow(on: root)
        polishSoftCombeaCrestMaterials(on: root)
    }

    private static func addRviBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRviBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRviBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softCombeaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRviStems(on root: SCNNode) {
        if root.childNode(withName: "htRviStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRviStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softCombeaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRviLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRviLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRviLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softCombeaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRviBees(on root: SCNNode) {
        if root.childNode(withName: "htRviBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRviBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softCombeaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRviDew(on root: SCNNode) {
        if root.childNode(withName: "htRviDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRviDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softCombeaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRviGrass(on root: SCNNode) {
        if root.childNode(withName: "htRviGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRviGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softCombeaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRviButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRviButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRviButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softCombeaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRviStone(on root: SCNNode) {
        if root.childNode(withName: "htRviStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRviStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softCombeaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRviSoil(on root: SCNNode) {
        if root.childNode(withName: "htRviSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRviSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCombeaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRviCloth(on root: SCNNode) {
        if root.childNode(withName: "htRviCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRviCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCombeaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRviBase(on root: SCNNode) {
        if root.childNode(withName: "htRviBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRviBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCombeaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRviShadow(on root: SCNNode) {
        if root.childNode(withName: "htRviShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRviShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCombeaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCombeaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
