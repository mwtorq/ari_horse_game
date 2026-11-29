import SceneKit
import UIKit

/// Soft HT SoftRunningPineCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRunningPineCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMaaBlooms(on: root)
        addMaaStems(on: root)
        addMaaLeaves(on: root)
        addMaaBees(on: root)
        addMaaDew(on: root)
        addMaaGrass(on: root)
        addMaaButterfly(on: root)
        addMaaStone(on: root)
        addMaaSoil(on: root)
        addMaaCloth(on: root)
        addMaaBase(on: root)
        addMaaShadow(on: root)
        polishSoftRunningPineCrestMaterials(on: root)
    }

    private static func addMaaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMaaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMaaBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softRunningPineCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMaaStems(on root: SCNNode) {
        if root.childNode(withName: "htMaaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMaaStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softRunningPineCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMaaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMaaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMaaLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softRunningPineCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMaaBees(on root: SCNNode) {
        if root.childNode(withName: "htMaaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMaaBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softRunningPineCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMaaDew(on root: SCNNode) {
        if root.childNode(withName: "htMaaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMaaDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softRunningPineCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMaaGrass(on root: SCNNode) {
        if root.childNode(withName: "htMaaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMaaGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softRunningPineCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMaaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMaaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMaaButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softRunningPineCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMaaStone(on root: SCNNode) {
        if root.childNode(withName: "htMaaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMaaStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softRunningPineCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMaaSoil(on root: SCNNode) {
        if root.childNode(withName: "htMaaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMaaSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRunningPineCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMaaCloth(on root: SCNNode) {
        if root.childNode(withName: "htMaaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMaaCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRunningPineCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMaaBase(on root: SCNNode) {
        if root.childNode(withName: "htMaaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMaaBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRunningPineCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMaaShadow(on root: SCNNode) {
        if root.childNode(withName: "htMaaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMaaShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRunningPineCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRunningPineCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
