import SceneKit
import UIKit

/// Soft HT SoftDentalSpeculumMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDentalSpeculumMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGEBBlooms(on: root)
        addGEBStems(on: root)
        addGEBLeaves(on: root)
        addGEBBees(on: root)
        addGEBDew(on: root)
        addGEBGrass(on: root)
        addGEBButterfly(on: root)
        addGEBStone(on: root)
        addGEBSoil(on: root)
        addGEBCloth(on: root)
        addGEBBase(on: root)
        addGEBShadow(on: root)
        polishSoftDentalSpeculumMossCrestMaterials(on: root)
    }

    private static func addGEBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGEBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEBBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softDentalSpeculumMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGEBStems(on root: SCNNode) {
        if root.childNode(withName: "htGEBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEBStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softDentalSpeculumMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGEBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGEBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEBLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softDentalSpeculumMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGEBBees(on root: SCNNode) {
        if root.childNode(withName: "htGEBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEBBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softDentalSpeculumMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGEBDew(on root: SCNNode) {
        if root.childNode(withName: "htGEBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEBDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softDentalSpeculumMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGEBGrass(on root: SCNNode) {
        if root.childNode(withName: "htGEBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEBGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softDentalSpeculumMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGEBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGEBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEBButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softDentalSpeculumMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGEBStone(on root: SCNNode) {
        if root.childNode(withName: "htGEBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEBStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softDentalSpeculumMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGEBSoil(on root: SCNNode) {
        if root.childNode(withName: "htGEBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEBSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDentalSpeculumMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGEBCloth(on root: SCNNode) {
        if root.childNode(withName: "htGEBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEBCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDentalSpeculumMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGEBBase(on root: SCNNode) {
        if root.childNode(withName: "htGEBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEBBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDentalSpeculumMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGEBShadow(on root: SCNNode) {
        if root.childNode(withName: "htGEBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEBShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDentalSpeculumMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDentalSpeculumMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
