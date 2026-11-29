import SceneKit
import UIKit

/// Soft HT MarigoldRing accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesMarigoldRingLook3D {

    static func applyAll(on root: SCNNode) {
        addMrgBlooms(on: root)
        addMrgStems(on: root)
        addMrgLeaves(on: root)
        addMrgBees(on: root)
        addMrgDew(on: root)
        addMrgGrass(on: root)
        addMrgButterfly(on: root)
        addMrgStone(on: root)
        addMrgSoil(on: root)
        addMrgCloth(on: root)
        addMrgBase(on: root)
        addMrgShadow(on: root)
        polishMarigoldRingMaterials(on: root)
    }

    private static func addMrgBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMrgBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMrgBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.marigoldRingBloom(index: i)
            b.position = SCNVector3(p.x + 0.6 + Float(i % 4) * 0.12, 0.12, p.z + 0.7 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMrgStems(on root: SCNNode) {
        if root.childNode(withName: "htMrgStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMrgStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.marigoldRingStem(index: i)
            st.position = SCNVector3(p.x + 0.6 + Float(i % 4) * 0.12, 0.06, p.z + 0.7 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMrgLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMrgLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMrgLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.marigoldRingLeaf(index: i)
            l.position = SCNVector3(p.x + 0.5499999999999999 + Float(i) * 0.12, 0.15, p.z + 0.6499999999999999)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMrgBees(on root: SCNNode) {
        if root.childNode(withName: "htMrgBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMrgBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.marigoldRingBee(index: i)
            b.position = SCNVector3(p.x + 0.7 + Float(i) * 0.12, 0.22, p.z + 0.7999999999999999)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMrgDew(on root: SCNNode) {
        if root.childNode(withName: "htMrgDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMrgDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.marigoldRingDew(index: i)
            d.position = SCNVector3(p.x + 0.65 + Float(i) * 0.08, 0.08, p.z + 0.75)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMrgGrass(on root: SCNNode) {
        if root.childNode(withName: "htMrgGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMrgGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.marigoldRingGrass(index: i)
            g.position = SCNVector3(p.x + 0.5 + Float(i) * 0.1, 0.13999999999999999, p.z + 0.6)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMrgButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMrgButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMrgButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.marigoldRingButterfly(index: i)
            b.position = SCNVector3(p.x + 0.75 + Float(i) * 0.2, 0.28, p.z + 0.85)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMrgStone(on root: SCNNode) {
        if root.childNode(withName: "htMrgStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMrgStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.marigoldRingStone(index: i)
            st.position = SCNVector3(p.x + 0.44999999999999996 + Float(i) * 0.18, 0.05, p.z + 0.85)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMrgSoil(on root: SCNNode) {
        if root.childNode(withName: "htMrgSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMrgSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let so = GeometryKit3D.marigoldRingSoil()
        so.position = SCNVector3(p.x + 0.75, 0.03, p.z + 0.75)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addMrgCloth(on root: SCNNode) {
        if root.childNode(withName: "htMrgCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMrgCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let c = GeometryKit3D.marigoldRingCloth()
        c.position = SCNVector3(p.x + 0.75, 0.04, p.z + 0.75)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addMrgBase(on root: SCNNode) {
        if root.childNode(withName: "htMrgBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMrgBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let b = GeometryKit3D.marigoldRingBase()
        b.position = SCNVector3(p.x + 0.75, 0.01, p.z + 0.75)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addMrgShadow(on root: SCNNode) {
        if root.childNode(withName: "htMrgShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMrgShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let sh = GeometryKit3D.marigoldRingShadow()
        sh.position = SCNVector3(p.x + 0.75, 0.005, p.z + 0.75)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishMarigoldRingMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
