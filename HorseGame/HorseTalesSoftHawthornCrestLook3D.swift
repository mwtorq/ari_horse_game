import SceneKit
import UIKit

/// Soft HT SoftHawthornCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHawthornCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHawBlooms(on: root)
        addHawStems(on: root)
        addHawLeaves(on: root)
        addHawBees(on: root)
        addHawDew(on: root)
        addHawGrass(on: root)
        addHawButterfly(on: root)
        addHawStone(on: root)
        addHawSoil(on: root)
        addHawCloth(on: root)
        addHawBase(on: root)
        addHawShadow(on: root)
        polishSoftHawthornCrestMaterials(on: root)
    }

    private static func addHawBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHawBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHawBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softHawthornCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHawStems(on root: SCNNode) {
        if root.childNode(withName: "htHawStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHawStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softHawthornCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHawLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHawLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHawLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softHawthornCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHawBees(on root: SCNNode) {
        if root.childNode(withName: "htHawBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHawBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softHawthornCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHawDew(on root: SCNNode) {
        if root.childNode(withName: "htHawDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHawDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softHawthornCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHawGrass(on root: SCNNode) {
        if root.childNode(withName: "htHawGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHawGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softHawthornCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHawButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHawButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHawButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softHawthornCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHawStone(on root: SCNNode) {
        if root.childNode(withName: "htHawStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHawStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softHawthornCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHawSoil(on root: SCNNode) {
        if root.childNode(withName: "htHawSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHawSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHawthornCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHawCloth(on root: SCNNode) {
        if root.childNode(withName: "htHawCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHawCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHawthornCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHawBase(on root: SCNNode) {
        if root.childNode(withName: "htHawBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHawBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHawthornCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHawShadow(on root: SCNNode) {
        if root.childNode(withName: "htHawShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHawShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHawthornCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHawthornCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
