import SceneKit
import UIKit

/// Soft HT SoftSoreNoMoreGelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSoreNoMoreGelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFDBBlooms(on: root)
        addFDBStems(on: root)
        addFDBLeaves(on: root)
        addFDBBees(on: root)
        addFDBDew(on: root)
        addFDBGrass(on: root)
        addFDBButterfly(on: root)
        addFDBStone(on: root)
        addFDBSoil(on: root)
        addFDBCloth(on: root)
        addFDBBase(on: root)
        addFDBShadow(on: root)
        polishSoftSoreNoMoreGelMossCrestMaterials(on: root)
    }

    private static func addFDBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFDBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDBBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softSoreNoMoreGelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFDBStems(on root: SCNNode) {
        if root.childNode(withName: "htFDBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDBStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softSoreNoMoreGelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFDBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFDBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDBLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softSoreNoMoreGelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFDBBees(on root: SCNNode) {
        if root.childNode(withName: "htFDBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDBBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softSoreNoMoreGelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFDBDew(on root: SCNNode) {
        if root.childNode(withName: "htFDBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDBDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softSoreNoMoreGelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFDBGrass(on root: SCNNode) {
        if root.childNode(withName: "htFDBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDBGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softSoreNoMoreGelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFDBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFDBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDBButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softSoreNoMoreGelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFDBStone(on root: SCNNode) {
        if root.childNode(withName: "htFDBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDBStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softSoreNoMoreGelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFDBSoil(on root: SCNNode) {
        if root.childNode(withName: "htFDBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDBSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSoreNoMoreGelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFDBCloth(on root: SCNNode) {
        if root.childNode(withName: "htFDBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDBCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSoreNoMoreGelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFDBBase(on root: SCNNode) {
        if root.childNode(withName: "htFDBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDBBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSoreNoMoreGelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFDBShadow(on root: SCNNode) {
        if root.childNode(withName: "htFDBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDBShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSoreNoMoreGelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSoreNoMoreGelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
