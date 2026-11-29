import SceneKit
import UIKit

/// Soft HT SoftHubbsiaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHubbsiaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addQviBlooms(on: root)
        addQviStems(on: root)
        addQviLeaves(on: root)
        addQviBees(on: root)
        addQviDew(on: root)
        addQviGrass(on: root)
        addQviButterfly(on: root)
        addQviStone(on: root)
        addQviSoil(on: root)
        addQviCloth(on: root)
        addQviBase(on: root)
        addQviShadow(on: root)
        polishSoftHubbsiaCrestMaterials(on: root)
    }

    private static func addQviBlooms(on root: SCNNode) {
        if root.childNode(withName: "htQviBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQviBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softHubbsiaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQviStems(on root: SCNNode) {
        if root.childNode(withName: "htQviStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQviStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softHubbsiaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQviLeaves(on root: SCNNode) {
        if root.childNode(withName: "htQviLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQviLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softHubbsiaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addQviBees(on root: SCNNode) {
        if root.childNode(withName: "htQviBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQviBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softHubbsiaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQviDew(on root: SCNNode) {
        if root.childNode(withName: "htQviDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQviDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softHubbsiaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addQviGrass(on root: SCNNode) {
        if root.childNode(withName: "htQviGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQviGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softHubbsiaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addQviButterfly(on root: SCNNode) {
        if root.childNode(withName: "htQviButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQviButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softHubbsiaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQviStone(on root: SCNNode) {
        if root.childNode(withName: "htQviStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQviStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softHubbsiaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQviSoil(on root: SCNNode) {
        if root.childNode(withName: "htQviSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQviSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHubbsiaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQviCloth(on root: SCNNode) {
        if root.childNode(withName: "htQviCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQviCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHubbsiaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQviBase(on root: SCNNode) {
        if root.childNode(withName: "htQviBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQviBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHubbsiaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQviShadow(on root: SCNNode) {
        if root.childNode(withName: "htQviShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQviShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHubbsiaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHubbsiaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
