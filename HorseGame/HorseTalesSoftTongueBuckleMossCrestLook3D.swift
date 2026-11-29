import SceneKit
import UIKit

/// Soft HT SoftTongueBuckleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTongueBuckleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCPBBlooms(on: root)
        addCPBStems(on: root)
        addCPBLeaves(on: root)
        addCPBBees(on: root)
        addCPBDew(on: root)
        addCPBGrass(on: root)
        addCPBButterfly(on: root)
        addCPBStone(on: root)
        addCPBSoil(on: root)
        addCPBCloth(on: root)
        addCPBBase(on: root)
        addCPBShadow(on: root)
        polishSoftTongueBuckleMossCrestMaterials(on: root)
    }

    private static func addCPBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCPBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPBBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softTongueBuckleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCPBStems(on root: SCNNode) {
        if root.childNode(withName: "htCPBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPBStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softTongueBuckleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCPBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCPBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPBLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softTongueBuckleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCPBBees(on root: SCNNode) {
        if root.childNode(withName: "htCPBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPBBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softTongueBuckleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCPBDew(on root: SCNNode) {
        if root.childNode(withName: "htCPBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPBDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softTongueBuckleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCPBGrass(on root: SCNNode) {
        if root.childNode(withName: "htCPBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPBGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softTongueBuckleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCPBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCPBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPBButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softTongueBuckleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCPBStone(on root: SCNNode) {
        if root.childNode(withName: "htCPBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPBStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softTongueBuckleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCPBSoil(on root: SCNNode) {
        if root.childNode(withName: "htCPBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPBSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTongueBuckleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCPBCloth(on root: SCNNode) {
        if root.childNode(withName: "htCPBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPBCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTongueBuckleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCPBBase(on root: SCNNode) {
        if root.childNode(withName: "htCPBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPBBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTongueBuckleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCPBShadow(on root: SCNNode) {
        if root.childNode(withName: "htCPBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPBShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTongueBuckleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTongueBuckleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
