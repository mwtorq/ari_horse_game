import SceneKit
import UIKit

/// Soft HT YarrowCluster accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesYarrowClusterLook3D {

    static func applyAll(on root: SCNNode) {
        addYarBlooms(on: root)
        addYarStems(on: root)
        addYarLeaves(on: root)
        addYarBees(on: root)
        addYarDew(on: root)
        addYarGrass(on: root)
        addYarButterfly(on: root)
        addYarStone(on: root)
        addYarSoil(on: root)
        addYarCloth(on: root)
        addYarBase(on: root)
        addYarShadow(on: root)
        polishYarrowClusterMaterials(on: root)
    }

    private static func addYarBlooms(on root: SCNNode) {
        if root.childNode(withName: "htYarBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYarBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.yarrowClusterBloom(index: i)
            b.position = SCNVector3(p.x + -0.3 + Float(i % 4) * 0.12, 0.14, p.z + 0.65 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYarStems(on root: SCNNode) {
        if root.childNode(withName: "htYarStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYarStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.yarrowClusterStem(index: i)
            st.position = SCNVector3(p.x + -0.3 + Float(i % 4) * 0.12, 0.07, p.z + 0.65 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYarLeaves(on root: SCNNode) {
        if root.childNode(withName: "htYarLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYarLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.yarrowClusterLeaf(index: i)
            l.position = SCNVector3(p.x + -0.35 + Float(i) * 0.12, 0.17, p.z + 0.6)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addYarBees(on root: SCNNode) {
        if root.childNode(withName: "htYarBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYarBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.yarrowClusterBee(index: i)
            b.position = SCNVector3(p.x + -0.19999999999999998 + Float(i) * 0.12, 0.24, p.z + 0.75)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYarDew(on root: SCNNode) {
        if root.childNode(withName: "htYarDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYarDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.yarrowClusterDew(index: i)
            d.position = SCNVector3(p.x + -0.25 + Float(i) * 0.08, 0.08, p.z + 0.7000000000000001)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addYarGrass(on root: SCNNode) {
        if root.childNode(withName: "htYarGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYarGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.yarrowClusterGrass(index: i)
            g.position = SCNVector3(p.x + -0.4 + Float(i) * 0.1, 0.16, p.z + 0.55)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addYarButterfly(on root: SCNNode) {
        if root.childNode(withName: "htYarButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYarButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.yarrowClusterButterfly(index: i)
            b.position = SCNVector3(p.x + -0.15 + Float(i) * 0.2, 0.3, p.z + 0.8)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYarStone(on root: SCNNode) {
        if root.childNode(withName: "htYarStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYarStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.yarrowClusterStone(index: i)
            st.position = SCNVector3(p.x + -0.44999999999999996 + Float(i) * 0.18, 0.05, p.z + 0.8)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYarSoil(on root: SCNNode) {
        if root.childNode(withName: "htYarSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYarSoil"
        let p = WorldCoords3D.place(.lawn)
        let so = GeometryKit3D.yarrowClusterSoil()
        so.position = SCNVector3(p.x + -0.15, 0.03, p.z + 0.7000000000000001)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addYarCloth(on root: SCNNode) {
        if root.childNode(withName: "htYarCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYarCloth"
        let p = WorldCoords3D.place(.lawn)
        let c = GeometryKit3D.yarrowClusterCloth()
        c.position = SCNVector3(p.x + -0.15, 0.04, p.z + 0.7000000000000001)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addYarBase(on root: SCNNode) {
        if root.childNode(withName: "htYarBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYarBase"
        let p = WorldCoords3D.place(.lawn)
        let b = GeometryKit3D.yarrowClusterBase()
        b.position = SCNVector3(p.x + -0.15, 0.01, p.z + 0.7000000000000001)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addYarShadow(on root: SCNNode) {
        if root.childNode(withName: "htYarShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYarShadow"
        let p = WorldCoords3D.place(.lawn)
        let sh = GeometryKit3D.yarrowClusterShadow()
        sh.position = SCNVector3(p.x + -0.15, 0.005, p.z + 0.7000000000000001)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishYarrowClusterMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
