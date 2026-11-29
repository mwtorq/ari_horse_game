import SceneKit
import UIKit

/// Soft HT HazelnutGrove accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesHazelnutGroveLook3D {

    static func applyAll(on root: SCNNode) {
        addHazBlooms(on: root)
        addHazStems(on: root)
        addHazLeaves(on: root)
        addHazBees(on: root)
        addHazDew(on: root)
        addHazGrass(on: root)
        addHazButterfly(on: root)
        addHazStone(on: root)
        addHazSoil(on: root)
        addHazCloth(on: root)
        addHazBase(on: root)
        addHazShadow(on: root)
        polishHazelnutGroveMaterials(on: root)
    }

    private static func addHazBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHazBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHazBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.hazelnutGroveBloom(index: i)
            b.position = SCNVector3(p.x + 0.5 + Float(i % 4) * 0.12, 0.35, p.z + -0.8 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHazStems(on root: SCNNode) {
        if root.childNode(withName: "htHazStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHazStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let s = GeometryKit3D.hazelnutGroveStem(index: i)
            s.position = SCNVector3(p.x + 0.5 + Float(i % 4) * 0.12, 0.175, p.z + -0.8 + Float(i / 4) * 0.12)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addHazLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHazLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHazLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.hazelnutGroveLeaf(index: i)
            l.position = SCNVector3(p.x + 0.45 + Float(i) * 0.12, 0.1, p.z + -0.8500000000000001)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHazBees(on root: SCNNode) {
        if root.childNode(withName: "htHazBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHazBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.hazelnutGroveBee(index: i)
            b.position = SCNVector3(p.x + 0.6 + Float(i) * 0.12, 0.5, p.z + -0.7000000000000001)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHazDew(on root: SCNNode) {
        if root.childNode(withName: "htHazDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHazDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.hazelnutGroveDew(index: i)
            d.position = SCNVector3(p.x + 0.55 + Float(i) * 0.08, 0.32999999999999996, p.z + -0.75)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHazGrass(on root: SCNNode) {
        if root.childNode(withName: "htHazGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHazGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.hazelnutGroveGrass(index: i)
            g.position = SCNVector3(p.x + 0.4 + Float(i) * 0.1, 0.1, p.z + -0.9)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHazButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHazButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHazButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.hazelnutGroveButterfly(index: i)
            b.position = SCNVector3(p.x + 0.65 + Float(i) * 0.2, 0.55, p.z + -0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHazStone(on root: SCNNode) {
        if root.childNode(withName: "htHazStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHazStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let s = GeometryKit3D.hazelnutGroveStone(index: i)
            s.position = SCNVector3(p.x + 0.35 + Float(i) * 0.18, 0.05, p.z + -0.65)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addHazSoil(on root: SCNNode) {
        if root.childNode(withName: "htHazSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHazSoil"
        let p = WorldCoords3D.place(.forest)
        let s = GeometryKit3D.hazelnutGroveSoil()
        s.position = SCNVector3(p.x + 0.65, 0.03, p.z + -0.75)
        group.addChildNode(s)
        root.addChildNode(group)
    }
    private static func addHazCloth(on root: SCNNode) {
        if root.childNode(withName: "htHazCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHazCloth"
        let p = WorldCoords3D.place(.forest)
        let c = GeometryKit3D.hazelnutGroveCloth()
        c.position = SCNVector3(p.x + 0.65, 0.04, p.z + -0.75)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addHazBase(on root: SCNNode) {
        if root.childNode(withName: "htHazBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHazBase"
        let p = WorldCoords3D.place(.forest)
        let b = GeometryKit3D.hazelnutGroveBase()
        b.position = SCNVector3(p.x + 0.65, 0.01, p.z + -0.75)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addHazShadow(on root: SCNNode) {
        if root.childNode(withName: "htHazShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHazShadow"
        let p = WorldCoords3D.place(.forest)
        let sh = GeometryKit3D.hazelnutGroveShadow()
        sh.position = SCNVector3(p.x + 0.65, 0.005, p.z + -0.75)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishHazelnutGroveMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
