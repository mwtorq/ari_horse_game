import SceneKit
import UIKit

/// Soft HT SoftElectricalTapeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftElectricalTapeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDHBBlooms(on: root)
        addDHBStems(on: root)
        addDHBLeaves(on: root)
        addDHBBees(on: root)
        addDHBDew(on: root)
        addDHBGrass(on: root)
        addDHBButterfly(on: root)
        addDHBStone(on: root)
        addDHBSoil(on: root)
        addDHBCloth(on: root)
        addDHBBase(on: root)
        addDHBShadow(on: root)
        polishSoftElectricalTapeMossCrestMaterials(on: root)
    }

    private static func addDHBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDHBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHBBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softElectricalTapeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDHBStems(on root: SCNNode) {
        if root.childNode(withName: "htDHBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHBStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softElectricalTapeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDHBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDHBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHBLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softElectricalTapeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDHBBees(on root: SCNNode) {
        if root.childNode(withName: "htDHBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHBBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softElectricalTapeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDHBDew(on root: SCNNode) {
        if root.childNode(withName: "htDHBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHBDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softElectricalTapeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDHBGrass(on root: SCNNode) {
        if root.childNode(withName: "htDHBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHBGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softElectricalTapeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDHBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDHBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHBButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softElectricalTapeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDHBStone(on root: SCNNode) {
        if root.childNode(withName: "htDHBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHBStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softElectricalTapeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDHBSoil(on root: SCNNode) {
        if root.childNode(withName: "htDHBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHBSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softElectricalTapeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDHBCloth(on root: SCNNode) {
        if root.childNode(withName: "htDHBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHBCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softElectricalTapeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDHBBase(on root: SCNNode) {
        if root.childNode(withName: "htDHBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHBBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softElectricalTapeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDHBShadow(on root: SCNNode) {
        if root.childNode(withName: "htDHBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHBShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softElectricalTapeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftElectricalTapeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
