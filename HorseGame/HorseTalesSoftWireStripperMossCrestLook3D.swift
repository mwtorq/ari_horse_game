import SceneKit
import UIKit

/// Soft HT SoftWireStripperMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWireStripperMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCWQBlooms(on: root)
        addCWQStems(on: root)
        addCWQLeaves(on: root)
        addCWQBees(on: root)
        addCWQDew(on: root)
        addCWQGrass(on: root)
        addCWQButterfly(on: root)
        addCWQStone(on: root)
        addCWQSoil(on: root)
        addCWQCloth(on: root)
        addCWQBase(on: root)
        addCWQShadow(on: root)
        polishSoftWireStripperMossCrestMaterials(on: root)
    }

    private static func addCWQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCWQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWQBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softWireStripperMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCWQStems(on root: SCNNode) {
        if root.childNode(withName: "htCWQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWQStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softWireStripperMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCWQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCWQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWQLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softWireStripperMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCWQBees(on root: SCNNode) {
        if root.childNode(withName: "htCWQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWQBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softWireStripperMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCWQDew(on root: SCNNode) {
        if root.childNode(withName: "htCWQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWQDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softWireStripperMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCWQGrass(on root: SCNNode) {
        if root.childNode(withName: "htCWQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWQGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softWireStripperMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCWQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCWQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWQButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softWireStripperMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCWQStone(on root: SCNNode) {
        if root.childNode(withName: "htCWQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWQStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softWireStripperMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCWQSoil(on root: SCNNode) {
        if root.childNode(withName: "htCWQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWQSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWireStripperMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCWQCloth(on root: SCNNode) {
        if root.childNode(withName: "htCWQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWQCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWireStripperMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCWQBase(on root: SCNNode) {
        if root.childNode(withName: "htCWQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWQBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWireStripperMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCWQShadow(on root: SCNNode) {
        if root.childNode(withName: "htCWQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWQShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWireStripperMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWireStripperMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
