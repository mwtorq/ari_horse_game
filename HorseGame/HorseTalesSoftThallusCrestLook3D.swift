import SceneKit
import UIKit

/// Soft HT SoftThallusCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftThallusCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHaaBlooms(on: root)
        addHaaStems(on: root)
        addHaaLeaves(on: root)
        addHaaBees(on: root)
        addHaaDew(on: root)
        addHaaGrass(on: root)
        addHaaButterfly(on: root)
        addHaaStone(on: root)
        addHaaSoil(on: root)
        addHaaCloth(on: root)
        addHaaBase(on: root)
        addHaaShadow(on: root)
        polishSoftThallusCrestMaterials(on: root)
    }

    private static func addHaaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHaaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHaaBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softThallusCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHaaStems(on root: SCNNode) {
        if root.childNode(withName: "htHaaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHaaStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softThallusCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHaaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHaaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHaaLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softThallusCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHaaBees(on root: SCNNode) {
        if root.childNode(withName: "htHaaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHaaBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softThallusCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHaaDew(on root: SCNNode) {
        if root.childNode(withName: "htHaaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHaaDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softThallusCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHaaGrass(on root: SCNNode) {
        if root.childNode(withName: "htHaaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHaaGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softThallusCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHaaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHaaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHaaButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softThallusCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHaaStone(on root: SCNNode) {
        if root.childNode(withName: "htHaaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHaaStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softThallusCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHaaSoil(on root: SCNNode) {
        if root.childNode(withName: "htHaaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHaaSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softThallusCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHaaCloth(on root: SCNNode) {
        if root.childNode(withName: "htHaaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHaaCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softThallusCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHaaBase(on root: SCNNode) {
        if root.childNode(withName: "htHaaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHaaBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softThallusCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHaaShadow(on root: SCNNode) {
        if root.childNode(withName: "htHaaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHaaShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softThallusCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftThallusCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
