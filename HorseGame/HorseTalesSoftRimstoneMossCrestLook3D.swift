import SceneKit
import UIKit

/// Soft HT SoftRimstoneMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRimstoneMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHgyBlooms(on: root)
        addHgyStems(on: root)
        addHgyLeaves(on: root)
        addHgyBees(on: root)
        addHgyDew(on: root)
        addHgyGrass(on: root)
        addHgyButterfly(on: root)
        addHgyStone(on: root)
        addHgySoil(on: root)
        addHgyCloth(on: root)
        addHgyBase(on: root)
        addHgyShadow(on: root)
        polishSoftRimstoneMossCrestMaterials(on: root)
    }

    private static func addHgyBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHgyBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHgyBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softRimstoneMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHgyStems(on root: SCNNode) {
        if root.childNode(withName: "htHgyStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHgyStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softRimstoneMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHgyLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHgyLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHgyLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softRimstoneMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHgyBees(on root: SCNNode) {
        if root.childNode(withName: "htHgyBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHgyBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softRimstoneMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHgyDew(on root: SCNNode) {
        if root.childNode(withName: "htHgyDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHgyDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softRimstoneMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHgyGrass(on root: SCNNode) {
        if root.childNode(withName: "htHgyGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHgyGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softRimstoneMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHgyButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHgyButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHgyButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softRimstoneMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHgyStone(on root: SCNNode) {
        if root.childNode(withName: "htHgyStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHgyStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softRimstoneMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHgySoil(on root: SCNNode) {
        if root.childNode(withName: "htHgySoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHgySoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRimstoneMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHgyCloth(on root: SCNNode) {
        if root.childNode(withName: "htHgyCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHgyCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRimstoneMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHgyBase(on root: SCNNode) {
        if root.childNode(withName: "htHgyBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHgyBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRimstoneMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHgyShadow(on root: SCNNode) {
        if root.childNode(withName: "htHgyShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHgyShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRimstoneMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRimstoneMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
