import SceneKit
import UIKit

/// Soft HT SoftOakBoleteCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOakBoleteCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addOalBlooms(on: root)
        addOalStems(on: root)
        addOalLeaves(on: root)
        addOalBees(on: root)
        addOalDew(on: root)
        addOalGrass(on: root)
        addOalButterfly(on: root)
        addOalStone(on: root)
        addOalSoil(on: root)
        addOalCloth(on: root)
        addOalBase(on: root)
        addOalShadow(on: root)
        polishSoftOakBoleteCrestMaterials(on: root)
    }

    private static func addOalBlooms(on root: SCNNode) {
        if root.childNode(withName: "htOalBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOalBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softOakBoleteCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOalStems(on root: SCNNode) {
        if root.childNode(withName: "htOalStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOalStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softOakBoleteCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOalLeaves(on root: SCNNode) {
        if root.childNode(withName: "htOalLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOalLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softOakBoleteCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addOalBees(on root: SCNNode) {
        if root.childNode(withName: "htOalBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOalBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softOakBoleteCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOalDew(on root: SCNNode) {
        if root.childNode(withName: "htOalDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOalDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softOakBoleteCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addOalGrass(on root: SCNNode) {
        if root.childNode(withName: "htOalGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOalGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softOakBoleteCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addOalButterfly(on root: SCNNode) {
        if root.childNode(withName: "htOalButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOalButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softOakBoleteCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOalStone(on root: SCNNode) {
        if root.childNode(withName: "htOalStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOalStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softOakBoleteCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOalSoil(on root: SCNNode) {
        if root.childNode(withName: "htOalSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOalSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOakBoleteCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOalCloth(on root: SCNNode) {
        if root.childNode(withName: "htOalCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOalCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOakBoleteCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOalBase(on root: SCNNode) {
        if root.childNode(withName: "htOalBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOalBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOakBoleteCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOalShadow(on root: SCNNode) {
        if root.childNode(withName: "htOalShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOalShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOakBoleteCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOakBoleteCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
