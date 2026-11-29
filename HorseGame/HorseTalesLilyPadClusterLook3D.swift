import SceneKit
import UIKit

/// Soft HT LilyPadCluster accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesLilyPadClusterLook3D {

    static func applyAll(on root: SCNNode) {
        addLpcBlooms(on: root)
        addLpcStems(on: root)
        addLpcLeaves(on: root)
        addLpcBees(on: root)
        addLpcDew(on: root)
        addLpcGrass(on: root)
        addLpcButterfly(on: root)
        addLpcStone(on: root)
        addLpcSoil(on: root)
        addLpcCloth(on: root)
        addLpcBase(on: root)
        addLpcShadow(on: root)
        polishLilyPadClusterMaterials(on: root)
    }

    private static func addLpcBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLpcBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLpcBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.lilyPadClusterBloom(index: i)
            b.position = SCNVector3(p.x + -0.5 + Float(i % 4) * 0.12, 0.08, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLpcStems(on root: SCNNode) {
        if root.childNode(withName: "htLpcStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLpcStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.lilyPadClusterStem(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i % 4) * 0.12, 0.04, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLpcLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLpcLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLpcLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.lilyPadClusterLeaf(index: i)
            l.position = SCNVector3(p.x + -0.55 + Float(i) * 0.12, 0.11, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLpcBees(on root: SCNNode) {
        if root.childNode(withName: "htLpcBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLpcBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.lilyPadClusterBee(index: i)
            b.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.16, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLpcDew(on root: SCNNode) {
        if root.childNode(withName: "htLpcDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLpcDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.lilyPadClusterDew(index: i)
            d.position = SCNVector3(p.x + -0.45 + Float(i) * 0.08, 0.06, p.z + 0.6000000000000001)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLpcGrass(on root: SCNNode) {
        if root.childNode(withName: "htLpcGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLpcGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.lilyPadClusterGrass(index: i)
            g.position = SCNVector3(p.x + -0.6 + Float(i) * 0.1, 0.1, p.z + 0.45000000000000007)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLpcButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLpcButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLpcButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.lilyPadClusterButterfly(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i) * 0.2, 0.22, p.z + 0.7000000000000001)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLpcStone(on root: SCNNode) {
        if root.childNode(withName: "htLpcStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLpcStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.lilyPadClusterStone(index: i)
            st.position = SCNVector3(p.x + -0.65 + Float(i) * 0.18, 0.05, p.z + 0.7000000000000001)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLpcSoil(on root: SCNNode) {
        if root.childNode(withName: "htLpcSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLpcSoil"
        let p = WorldCoords3D.place(.beach)
        let so = GeometryKit3D.lilyPadClusterSoil()
        so.position = SCNVector3(p.x + -0.35, 0.03, p.z + 0.6000000000000001)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addLpcCloth(on root: SCNNode) {
        if root.childNode(withName: "htLpcCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLpcCloth"
        let p = WorldCoords3D.place(.beach)
        let c = GeometryKit3D.lilyPadClusterCloth()
        c.position = SCNVector3(p.x + -0.35, 0.04, p.z + 0.6000000000000001)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addLpcBase(on root: SCNNode) {
        if root.childNode(withName: "htLpcBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLpcBase"
        let p = WorldCoords3D.place(.beach)
        let b = GeometryKit3D.lilyPadClusterBase()
        b.position = SCNVector3(p.x + -0.35, 0.01, p.z + 0.6000000000000001)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addLpcShadow(on root: SCNNode) {
        if root.childNode(withName: "htLpcShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLpcShadow"
        let p = WorldCoords3D.place(.beach)
        let sh = GeometryKit3D.lilyPadClusterShadow()
        sh.position = SCNVector3(p.x + -0.35, 0.005, p.z + 0.6000000000000001)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishLilyPadClusterMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
