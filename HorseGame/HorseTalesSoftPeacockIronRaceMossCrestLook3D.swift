import SceneKit
import UIKit

/// Soft HT SoftPeacockIronRaceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPeacockIronRaceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGNBBlooms(on: root)
        addGNBStems(on: root)
        addGNBLeaves(on: root)
        addGNBBees(on: root)
        addGNBDew(on: root)
        addGNBGrass(on: root)
        addGNBButterfly(on: root)
        addGNBStone(on: root)
        addGNBSoil(on: root)
        addGNBCloth(on: root)
        addGNBBase(on: root)
        addGNBShadow(on: root)
        polishSoftPeacockIronRaceMossCrestMaterials(on: root)
    }

    private static func addGNBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGNBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNBBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPeacockIronRaceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGNBStems(on root: SCNNode) {
        if root.childNode(withName: "htGNBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNBStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPeacockIronRaceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGNBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGNBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNBLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPeacockIronRaceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGNBBees(on root: SCNNode) {
        if root.childNode(withName: "htGNBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNBBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPeacockIronRaceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGNBDew(on root: SCNNode) {
        if root.childNode(withName: "htGNBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNBDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPeacockIronRaceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGNBGrass(on root: SCNNode) {
        if root.childNode(withName: "htGNBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNBGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPeacockIronRaceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGNBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGNBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNBButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPeacockIronRaceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGNBStone(on root: SCNNode) {
        if root.childNode(withName: "htGNBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNBStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPeacockIronRaceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGNBSoil(on root: SCNNode) {
        if root.childNode(withName: "htGNBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNBSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPeacockIronRaceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGNBCloth(on root: SCNNode) {
        if root.childNode(withName: "htGNBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNBCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPeacockIronRaceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGNBBase(on root: SCNNode) {
        if root.childNode(withName: "htGNBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNBBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPeacockIronRaceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGNBShadow(on root: SCNNode) {
        if root.childNode(withName: "htGNBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNBShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPeacockIronRaceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPeacockIronRaceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
