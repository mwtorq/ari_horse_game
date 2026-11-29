import SceneKit
import UIKit

/// Soft HT TulipCluster accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesTulipClusterLook3D {

    static func applyAll(on root: SCNNode) {
        addTulBlooms(on: root)
        addTulStems(on: root)
        addTulLeaves(on: root)
        addTulBees(on: root)
        addTulDew(on: root)
        addTulGrass(on: root)
        addTulButterfly(on: root)
        addTulStone(on: root)
        addTulSoil(on: root)
        addTulCloth(on: root)
        addTulBase(on: root)
        addTulShadow(on: root)
        polishTulipClusterMaterials(on: root)
    }

    private static func addTulBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTulBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTulBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.tulipClusterBloom(index: i)
            b.position = SCNVector3(p.x + 1.2 + Float(i % 4) * 0.12, 0.18, p.z + -0.25 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTulStems(on root: SCNNode) {
        if root.childNode(withName: "htTulStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTulStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let s = GeometryKit3D.tulipClusterStem(index: i)
            s.position = SCNVector3(p.x + 1.2 + Float(i % 4) * 0.12, 0.08, p.z + -0.25 + Float(i / 4) * 0.12)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addTulLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTulLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTulLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.tulipClusterLeaf(index: i)
            l.position = SCNVector3(p.x + 1.15 + Float(i) * 0.12, 0.07, p.z + -0.3)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTulBees(on root: SCNNode) {
        if root.childNode(withName: "htTulBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTulBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.tulipClusterBee(index: i)
            b.position = SCNVector3(p.x + 1.3 + Float(i) * 0.12, 0.32, p.z + -0.15)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTulDew(on root: SCNNode) {
        if root.childNode(withName: "htTulDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTulDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.tulipClusterDew(index: i)
            d.position = SCNVector3(p.x + 1.25 + Float(i) * 0.08, 0.16, p.z + -0.2)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTulGrass(on root: SCNNode) {
        if root.childNode(withName: "htTulGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTulGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.tulipClusterGrass(index: i)
            g.position = SCNVector3(p.x + 1.0999999999999999 + Float(i) * 0.1, 0.1, p.z + -0.35)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTulButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTulButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTulButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.tulipClusterButterfly(index: i)
            b.position = SCNVector3(p.x + 1.3499999999999999 + Float(i) * 0.2, 0.38, p.z + -0.1)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTulStone(on root: SCNNode) {
        if root.childNode(withName: "htTulStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTulStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let s = GeometryKit3D.tulipClusterStone(index: i)
            s.position = SCNVector3(p.x + 1.05 + Float(i) * 0.18, 0.05, p.z + -0.1)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addTulSoil(on root: SCNNode) {
        if root.childNode(withName: "htTulSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTulSoil"
        let p = WorldCoords3D.place(.lawn)
        let s = GeometryKit3D.tulipClusterSoil()
        s.position = SCNVector3(p.x + 1.3499999999999999, 0.03, p.z + -0.2)
        group.addChildNode(s)
        root.addChildNode(group)
    }
    private static func addTulCloth(on root: SCNNode) {
        if root.childNode(withName: "htTulCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTulCloth"
        let p = WorldCoords3D.place(.lawn)
        let c = GeometryKit3D.tulipClusterCloth()
        c.position = SCNVector3(p.x + 1.3499999999999999, 0.04, p.z + -0.2)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addTulBase(on root: SCNNode) {
        if root.childNode(withName: "htTulBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTulBase"
        let p = WorldCoords3D.place(.lawn)
        let b = GeometryKit3D.tulipClusterBase()
        b.position = SCNVector3(p.x + 1.3499999999999999, 0.01, p.z + -0.2)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addTulShadow(on root: SCNNode) {
        if root.childNode(withName: "htTulShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTulShadow"
        let p = WorldCoords3D.place(.lawn)
        let sh = GeometryKit3D.tulipClusterShadow()
        sh.position = SCNVector3(p.x + 1.3499999999999999, 0.005, p.z + -0.2)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishTulipClusterMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
