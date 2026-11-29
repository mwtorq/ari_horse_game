import SceneKit
import UIKit

/// Soft HT SoftNippleFittingMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNippleFittingMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCSQBlooms(on: root)
        addCSQStems(on: root)
        addCSQLeaves(on: root)
        addCSQBees(on: root)
        addCSQDew(on: root)
        addCSQGrass(on: root)
        addCSQButterfly(on: root)
        addCSQStone(on: root)
        addCSQSoil(on: root)
        addCSQCloth(on: root)
        addCSQBase(on: root)
        addCSQShadow(on: root)
        polishSoftNippleFittingMossCrestMaterials(on: root)
    }

    private static func addCSQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCSQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSQBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softNippleFittingMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCSQStems(on root: SCNNode) {
        if root.childNode(withName: "htCSQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSQStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softNippleFittingMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCSQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCSQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSQLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softNippleFittingMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCSQBees(on root: SCNNode) {
        if root.childNode(withName: "htCSQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSQBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softNippleFittingMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCSQDew(on root: SCNNode) {
        if root.childNode(withName: "htCSQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSQDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softNippleFittingMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCSQGrass(on root: SCNNode) {
        if root.childNode(withName: "htCSQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSQGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softNippleFittingMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCSQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCSQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSQButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softNippleFittingMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCSQStone(on root: SCNNode) {
        if root.childNode(withName: "htCSQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSQStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softNippleFittingMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCSQSoil(on root: SCNNode) {
        if root.childNode(withName: "htCSQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSQSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNippleFittingMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCSQCloth(on root: SCNNode) {
        if root.childNode(withName: "htCSQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSQCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNippleFittingMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCSQBase(on root: SCNNode) {
        if root.childNode(withName: "htCSQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSQBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNippleFittingMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCSQShadow(on root: SCNNode) {
        if root.childNode(withName: "htCSQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSQShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNippleFittingMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNippleFittingMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
