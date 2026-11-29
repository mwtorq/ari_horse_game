import SceneKit
import UIKit

/// Soft HT SoftBorageCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBorageCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBorBlooms(on: root)
        addBorStems(on: root)
        addBorLeaves(on: root)
        addBorBees(on: root)
        addBorDew(on: root)
        addBorGrass(on: root)
        addBorButterfly(on: root)
        addBorStone(on: root)
        addBorSoil(on: root)
        addBorCloth(on: root)
        addBorBase(on: root)
        addBorShadow(on: root)
        polishSoftBorageCrestMaterials(on: root)
    }

    private static func addBorBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBorBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBorBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBorageCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBorStems(on root: SCNNode) {
        if root.childNode(withName: "htBorStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBorStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBorageCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBorLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBorLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBorLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBorageCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBorBees(on root: SCNNode) {
        if root.childNode(withName: "htBorBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBorBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBorageCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBorDew(on root: SCNNode) {
        if root.childNode(withName: "htBorDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBorDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBorageCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBorGrass(on root: SCNNode) {
        if root.childNode(withName: "htBorGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBorGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBorageCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBorButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBorButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBorButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBorageCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBorStone(on root: SCNNode) {
        if root.childNode(withName: "htBorStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBorStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBorageCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBorSoil(on root: SCNNode) {
        if root.childNode(withName: "htBorSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBorSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBorageCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBorCloth(on root: SCNNode) {
        if root.childNode(withName: "htBorCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBorCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBorageCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBorBase(on root: SCNNode) {
        if root.childNode(withName: "htBorBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBorBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBorageCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBorShadow(on root: SCNNode) {
        if root.childNode(withName: "htBorShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBorShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBorageCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBorageCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
