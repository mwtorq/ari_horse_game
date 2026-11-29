import SceneKit
import UIKit

/// Soft HT BaptisiaSpike accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesBaptisiaSpikeLook3D {

    static func applyAll(on root: SCNNode) {
        addBapBlooms(on: root)
        addBapStems(on: root)
        addBapLeaves(on: root)
        addBapBees(on: root)
        addBapDew(on: root)
        addBapGrass(on: root)
        addBapButterfly(on: root)
        addBapStone(on: root)
        addBapSoil(on: root)
        addBapCloth(on: root)
        addBapBase(on: root)
        addBapShadow(on: root)
        polishBaptisiaSpikeMaterials(on: root)
    }

    private static func addBapBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBapBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBapBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.baptisiaSpikeBloom(index: i)
            b.position = SCNVector3(p.x + 0.6 + Float(i % 4) * 0.12, 0.24, p.z + -0.4 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBapStems(on root: SCNNode) {
        if root.childNode(withName: "htBapStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBapStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.baptisiaSpikeStem(index: i)
            st.position = SCNVector3(p.x + 0.6 + Float(i % 4) * 0.12, 0.12, p.z + -0.4 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBapLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBapLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBapLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.baptisiaSpikeLeaf(index: i)
            l.position = SCNVector3(p.x + 0.55 + Float(i) * 0.12, 0.27, p.z + -0.45)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBapBees(on root: SCNNode) {
        if root.childNode(withName: "htBapBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBapBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.baptisiaSpikeBee(index: i)
            b.position = SCNVector3(p.x + 0.7 + Float(i) * 0.12, 0.34, p.z + -0.3)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBapDew(on root: SCNNode) {
        if root.childNode(withName: "htBapDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBapDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.baptisiaSpikeDew(index: i)
            d.position = SCNVector3(p.x + 0.65 + Float(i) * 0.08, 0.13, p.z + -0.35)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBapGrass(on root: SCNNode) {
        if root.childNode(withName: "htBapGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBapGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.baptisiaSpikeGrass(index: i)
            g.position = SCNVector3(p.x + 0.5 + Float(i) * 0.1, 0.26, p.z + -0.5)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBapButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBapButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBapButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.baptisiaSpikeButterfly(index: i)
            b.position = SCNVector3(p.x + 0.75 + Float(i) * 0.2, 0.4, p.z + -0.25)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBapStone(on root: SCNNode) {
        if root.childNode(withName: "htBapStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBapStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.baptisiaSpikeStone(index: i)
            st.position = SCNVector3(p.x + 0.45 + Float(i) * 0.18, 0.05, p.z + -0.25)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBapSoil(on root: SCNNode) {
        if root.childNode(withName: "htBapSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBapSoil"
        let p = WorldCoords3D.place(.pasture)
        let so = GeometryKit3D.baptisiaSpikeSoil()
        so.position = SCNVector3(p.x + 0.75, 0.03, p.z + -0.35)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addBapCloth(on root: SCNNode) {
        if root.childNode(withName: "htBapCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBapCloth"
        let p = WorldCoords3D.place(.pasture)
        let c = GeometryKit3D.baptisiaSpikeCloth()
        c.position = SCNVector3(p.x + 0.75, 0.04, p.z + -0.35)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addBapBase(on root: SCNNode) {
        if root.childNode(withName: "htBapBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBapBase"
        let p = WorldCoords3D.place(.pasture)
        let b = GeometryKit3D.baptisiaSpikeBase()
        b.position = SCNVector3(p.x + 0.75, 0.01, p.z + -0.35)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addBapShadow(on root: SCNNode) {
        if root.childNode(withName: "htBapShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBapShadow"
        let p = WorldCoords3D.place(.pasture)
        let sh = GeometryKit3D.baptisiaSpikeShadow()
        sh.position = SCNVector3(p.x + 0.75, 0.005, p.z + -0.35)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishBaptisiaSpikeMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
