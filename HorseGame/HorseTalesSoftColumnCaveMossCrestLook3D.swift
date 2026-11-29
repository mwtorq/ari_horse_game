import SceneKit
import UIKit

/// Soft HT SoftColumnCaveMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftColumnCaveMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDgyBlooms(on: root)
        addDgyStems(on: root)
        addDgyLeaves(on: root)
        addDgyBees(on: root)
        addDgyDew(on: root)
        addDgyGrass(on: root)
        addDgyButterfly(on: root)
        addDgyStone(on: root)
        addDgySoil(on: root)
        addDgyCloth(on: root)
        addDgyBase(on: root)
        addDgyShadow(on: root)
        polishSoftColumnCaveMossCrestMaterials(on: root)
    }

    private static func addDgyBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDgyBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDgyBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softColumnCaveMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDgyStems(on root: SCNNode) {
        if root.childNode(withName: "htDgyStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDgyStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softColumnCaveMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDgyLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDgyLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDgyLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softColumnCaveMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDgyBees(on root: SCNNode) {
        if root.childNode(withName: "htDgyBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDgyBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softColumnCaveMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDgyDew(on root: SCNNode) {
        if root.childNode(withName: "htDgyDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDgyDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softColumnCaveMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDgyGrass(on root: SCNNode) {
        if root.childNode(withName: "htDgyGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDgyGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softColumnCaveMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDgyButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDgyButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDgyButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softColumnCaveMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDgyStone(on root: SCNNode) {
        if root.childNode(withName: "htDgyStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDgyStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softColumnCaveMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDgySoil(on root: SCNNode) {
        if root.childNode(withName: "htDgySoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDgySoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softColumnCaveMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDgyCloth(on root: SCNNode) {
        if root.childNode(withName: "htDgyCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDgyCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softColumnCaveMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDgyBase(on root: SCNNode) {
        if root.childNode(withName: "htDgyBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDgyBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softColumnCaveMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDgyShadow(on root: SCNNode) {
        if root.childNode(withName: "htDgyShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDgyShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softColumnCaveMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftColumnCaveMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
