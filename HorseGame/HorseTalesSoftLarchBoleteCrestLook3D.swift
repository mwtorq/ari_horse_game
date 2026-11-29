import SceneKit
import UIKit

/// Soft HT SoftLarchBoleteCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLarchBoleteCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addLarBlooms(on: root)
        addLarStems(on: root)
        addLarLeaves(on: root)
        addLarBees(on: root)
        addLarDew(on: root)
        addLarGrass(on: root)
        addLarButterfly(on: root)
        addLarStone(on: root)
        addLarSoil(on: root)
        addLarCloth(on: root)
        addLarBase(on: root)
        addLarShadow(on: root)
        polishSoftLarchBoleteCrestMaterials(on: root)
    }

    private static func addLarBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLarBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLarBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softLarchBoleteCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLarStems(on root: SCNNode) {
        if root.childNode(withName: "htLarStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLarStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softLarchBoleteCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLarLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLarLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLarLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softLarchBoleteCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLarBees(on root: SCNNode) {
        if root.childNode(withName: "htLarBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLarBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softLarchBoleteCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLarDew(on root: SCNNode) {
        if root.childNode(withName: "htLarDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLarDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softLarchBoleteCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLarGrass(on root: SCNNode) {
        if root.childNode(withName: "htLarGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLarGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softLarchBoleteCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLarButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLarButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLarButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softLarchBoleteCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLarStone(on root: SCNNode) {
        if root.childNode(withName: "htLarStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLarStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softLarchBoleteCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLarSoil(on root: SCNNode) {
        if root.childNode(withName: "htLarSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLarSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLarchBoleteCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLarCloth(on root: SCNNode) {
        if root.childNode(withName: "htLarCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLarCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLarchBoleteCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLarBase(on root: SCNNode) {
        if root.childNode(withName: "htLarBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLarBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLarchBoleteCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLarShadow(on root: SCNNode) {
        if root.childNode(withName: "htLarShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLarShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLarchBoleteCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLarchBoleteCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
