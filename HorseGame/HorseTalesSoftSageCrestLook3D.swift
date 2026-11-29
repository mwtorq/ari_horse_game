import SceneKit
import UIKit

/// Soft HT SoftSageCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSageCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSajBlooms(on: root)
        addSajStems(on: root)
        addSajLeaves(on: root)
        addSajBees(on: root)
        addSajDew(on: root)
        addSajGrass(on: root)
        addSajButterfly(on: root)
        addSajStone(on: root)
        addSajSoil(on: root)
        addSajCloth(on: root)
        addSajBase(on: root)
        addSajShadow(on: root)
        polishSoftSageCrestMaterials(on: root)
    }

    private static func addSajBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSajBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSajBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSageCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSajStems(on root: SCNNode) {
        if root.childNode(withName: "htSajStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSajStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSageCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSajLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSajLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSajLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSageCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSajBees(on root: SCNNode) {
        if root.childNode(withName: "htSajBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSajBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSageCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSajDew(on root: SCNNode) {
        if root.childNode(withName: "htSajDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSajDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSageCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSajGrass(on root: SCNNode) {
        if root.childNode(withName: "htSajGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSajGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSageCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSajButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSajButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSajButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSageCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSajStone(on root: SCNNode) {
        if root.childNode(withName: "htSajStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSajStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSageCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSajSoil(on root: SCNNode) {
        if root.childNode(withName: "htSajSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSajSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSageCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSajCloth(on root: SCNNode) {
        if root.childNode(withName: "htSajCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSajCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSageCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSajBase(on root: SCNNode) {
        if root.childNode(withName: "htSajBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSajBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSageCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSajShadow(on root: SCNNode) {
        if root.childNode(withName: "htSajShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSajShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSageCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSageCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
