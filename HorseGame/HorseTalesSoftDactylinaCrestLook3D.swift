import SceneKit
import UIKit

/// Soft HT SoftDactylinaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDactylinaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addWmiBlooms(on: root)
        addWmiStems(on: root)
        addWmiLeaves(on: root)
        addWmiBees(on: root)
        addWmiDew(on: root)
        addWmiGrass(on: root)
        addWmiButterfly(on: root)
        addWmiStone(on: root)
        addWmiSoil(on: root)
        addWmiCloth(on: root)
        addWmiBase(on: root)
        addWmiShadow(on: root)
        polishSoftDactylinaCrestMaterials(on: root)
    }

    private static func addWmiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWmiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmiBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softDactylinaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWmiStems(on root: SCNNode) {
        if root.childNode(withName: "htWmiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmiStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softDactylinaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWmiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWmiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmiLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softDactylinaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWmiBees(on root: SCNNode) {
        if root.childNode(withName: "htWmiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmiBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softDactylinaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWmiDew(on root: SCNNode) {
        if root.childNode(withName: "htWmiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmiDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softDactylinaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWmiGrass(on root: SCNNode) {
        if root.childNode(withName: "htWmiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmiGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softDactylinaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWmiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWmiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmiButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softDactylinaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWmiStone(on root: SCNNode) {
        if root.childNode(withName: "htWmiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmiStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softDactylinaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWmiSoil(on root: SCNNode) {
        if root.childNode(withName: "htWmiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmiSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDactylinaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWmiCloth(on root: SCNNode) {
        if root.childNode(withName: "htWmiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmiCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDactylinaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWmiBase(on root: SCNNode) {
        if root.childNode(withName: "htWmiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmiBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDactylinaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWmiShadow(on root: SCNNode) {
        if root.childNode(withName: "htWmiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmiShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDactylinaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDactylinaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
