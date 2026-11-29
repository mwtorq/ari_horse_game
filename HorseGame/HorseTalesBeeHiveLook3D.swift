import SceneKit
import UIKit

/// Soft HT BeeHive accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesBeeHiveLook3D {

    static func applyAll(on root: SCNNode) {
        addBhvBlooms(on: root)
        addBhvStems(on: root)
        addBhvLeaves(on: root)
        addBhvBees(on: root)
        addBhvDew(on: root)
        addBhvGrass(on: root)
        addBhvButterfly(on: root)
        addBhvStone(on: root)
        addBhvSoil(on: root)
        addBhvCloth(on: root)
        addBhvBase(on: root)
        addBhvShadow(on: root)
        polishBeeHiveMaterials(on: root)
    }

    private static func addBhvBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBhvBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBhvBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.beeHiveBloom(index: i)
            b.position = SCNVector3(p.x + 0.4 + Float(i % 4) * 0.12, 0.25, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBhvStems(on root: SCNNode) {
        if root.childNode(withName: "htBhvStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBhvStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.beeHiveStem(index: i)
            st.position = SCNVector3(p.x + 0.4 + Float(i % 4) * 0.12, 0.12, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBhvLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBhvLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBhvLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.beeHiveLeaf(index: i)
            l.position = SCNVector3(p.x + 0.35000000000000003 + Float(i) * 0.12, 0.28, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBhvBees(on root: SCNNode) {
        if root.childNode(withName: "htBhvBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBhvBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.beeHiveBee(index: i)
            b.position = SCNVector3(p.x + 0.5 + Float(i) * 0.12, 0.35, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBhvDew(on root: SCNNode) {
        if root.childNode(withName: "htBhvDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBhvDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.beeHiveDew(index: i)
            d.position = SCNVector3(p.x + 0.45 + Float(i) * 0.08, 0.15, p.z + 0.6000000000000001)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBhvGrass(on root: SCNNode) {
        if root.childNode(withName: "htBhvGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBhvGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.beeHiveGrass(index: i)
            g.position = SCNVector3(p.x + 0.30000000000000004 + Float(i) * 0.1, 0.27, p.z + 0.45000000000000007)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBhvButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBhvButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBhvButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.beeHiveButterfly(index: i)
            b.position = SCNVector3(p.x + 0.55 + Float(i) * 0.2, 0.41, p.z + 0.7000000000000001)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBhvStone(on root: SCNNode) {
        if root.childNode(withName: "htBhvStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBhvStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.beeHiveStone(index: i)
            st.position = SCNVector3(p.x + 0.25 + Float(i) * 0.18, 0.05, p.z + 0.7000000000000001)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBhvSoil(on root: SCNNode) {
        if root.childNode(withName: "htBhvSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBhvSoil"
        let p = WorldCoords3D.place(.orchard)
        let so = GeometryKit3D.beeHiveSoil()
        so.position = SCNVector3(p.x + 0.55, 0.03, p.z + 0.6000000000000001)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addBhvCloth(on root: SCNNode) {
        if root.childNode(withName: "htBhvCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBhvCloth"
        let p = WorldCoords3D.place(.orchard)
        let c = GeometryKit3D.beeHiveCloth()
        c.position = SCNVector3(p.x + 0.55, 0.04, p.z + 0.6000000000000001)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addBhvBase(on root: SCNNode) {
        if root.childNode(withName: "htBhvBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBhvBase"
        let p = WorldCoords3D.place(.orchard)
        let b = GeometryKit3D.beeHiveBase()
        b.position = SCNVector3(p.x + 0.55, 0.01, p.z + 0.6000000000000001)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addBhvShadow(on root: SCNNode) {
        if root.childNode(withName: "htBhvShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBhvShadow"
        let p = WorldCoords3D.place(.orchard)
        let sh = GeometryKit3D.beeHiveShadow()
        sh.position = SCNVector3(p.x + 0.55, 0.005, p.z + 0.6000000000000001)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishBeeHiveMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
