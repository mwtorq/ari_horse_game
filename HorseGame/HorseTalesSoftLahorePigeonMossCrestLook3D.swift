import SceneKit
import UIKit

/// Soft HT SoftLahorePigeonMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLahorePigeonMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBPBBlooms(on: root)
        addBPBStems(on: root)
        addBPBLeaves(on: root)
        addBPBBees(on: root)
        addBPBDew(on: root)
        addBPBGrass(on: root)
        addBPBButterfly(on: root)
        addBPBStone(on: root)
        addBPBSoil(on: root)
        addBPBCloth(on: root)
        addBPBBase(on: root)
        addBPBShadow(on: root)
        polishSoftLahorePigeonMossCrestMaterials(on: root)
    }

    private static func addBPBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBPBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPBBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softLahorePigeonMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBPBStems(on root: SCNNode) {
        if root.childNode(withName: "htBPBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPBStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softLahorePigeonMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBPBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBPBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPBLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softLahorePigeonMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBPBBees(on root: SCNNode) {
        if root.childNode(withName: "htBPBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPBBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softLahorePigeonMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBPBDew(on root: SCNNode) {
        if root.childNode(withName: "htBPBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPBDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softLahorePigeonMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBPBGrass(on root: SCNNode) {
        if root.childNode(withName: "htBPBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPBGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softLahorePigeonMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBPBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBPBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPBButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softLahorePigeonMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBPBStone(on root: SCNNode) {
        if root.childNode(withName: "htBPBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPBStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softLahorePigeonMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBPBSoil(on root: SCNNode) {
        if root.childNode(withName: "htBPBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPBSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLahorePigeonMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBPBCloth(on root: SCNNode) {
        if root.childNode(withName: "htBPBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPBCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLahorePigeonMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBPBBase(on root: SCNNode) {
        if root.childNode(withName: "htBPBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPBBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLahorePigeonMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBPBShadow(on root: SCNNode) {
        if root.childNode(withName: "htBPBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPBShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLahorePigeonMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLahorePigeonMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
