import SceneKit
import UIKit

/// Soft HT HydrangeaMound accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesHydrangeaMoundLook3D {

    static func applyAll(on root: SCNNode) {
        addHydBlooms(on: root)
        addHydStems(on: root)
        addHydLeaves(on: root)
        addHydBees(on: root)
        addHydDew(on: root)
        addHydGrass(on: root)
        addHydButterfly(on: root)
        addHydStone(on: root)
        addHydSoil(on: root)
        addHydCloth(on: root)
        addHydBase(on: root)
        addHydShadow(on: root)
        polishHydrangeaMoundMaterials(on: root)
    }

    private static func addHydBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHydBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHydBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.hydrangeaMoundBloom(index: i)
            b.position = SCNVector3(p.x + 0.2 + Float(i % 4) * 0.12, 0.22, p.z + 1.2 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHydStems(on root: SCNNode) {
        if root.childNode(withName: "htHydStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHydStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let s = GeometryKit3D.hydrangeaMoundStem(index: i)
            s.position = SCNVector3(p.x + 0.2 + Float(i % 4) * 0.12, 0.1, p.z + 1.2 + Float(i / 4) * 0.12)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addHydLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHydLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHydLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.hydrangeaMoundLeaf(index: i)
            l.position = SCNVector3(p.x + 0.15000000000000002 + Float(i) * 0.12, 0.08, p.z + 1.15)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHydBees(on root: SCNNode) {
        if root.childNode(withName: "htHydBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHydBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.hydrangeaMoundBee(index: i)
            b.position = SCNVector3(p.x + 0.30000000000000004 + Float(i) * 0.12, 0.36, p.z + 1.3)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHydDew(on root: SCNNode) {
        if root.childNode(withName: "htHydDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHydDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.hydrangeaMoundDew(index: i)
            d.position = SCNVector3(p.x + 0.25 + Float(i) * 0.08, 0.18, p.z + 1.25)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHydGrass(on root: SCNNode) {
        if root.childNode(withName: "htHydGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHydGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.hydrangeaMoundGrass(index: i)
            g.position = SCNVector3(p.x + 0.1 + Float(i) * 0.1, 0.1, p.z + 1.0999999999999999)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHydButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHydButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHydButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.hydrangeaMoundButterfly(index: i)
            b.position = SCNVector3(p.x + 0.35 + Float(i) * 0.2, 0.42, p.z + 1.3499999999999999)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHydStone(on root: SCNNode) {
        if root.childNode(withName: "htHydStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHydStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let s = GeometryKit3D.hydrangeaMoundStone(index: i)
            s.position = SCNVector3(p.x + 0.05000000000000002 + Float(i) * 0.18, 0.05, p.z + 1.3499999999999999)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addHydSoil(on root: SCNNode) {
        if root.childNode(withName: "htHydSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHydSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let s = GeometryKit3D.hydrangeaMoundSoil()
        s.position = SCNVector3(p.x + 0.35, 0.03, p.z + 1.25)
        group.addChildNode(s)
        root.addChildNode(group)
    }
    private static func addHydCloth(on root: SCNNode) {
        if root.childNode(withName: "htHydCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHydCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let c = GeometryKit3D.hydrangeaMoundCloth()
        c.position = SCNVector3(p.x + 0.35, 0.04, p.z + 1.25)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addHydBase(on root: SCNNode) {
        if root.childNode(withName: "htHydBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHydBase"
        let p = WorldCoords3D.place(.frankGarden)
        let b = GeometryKit3D.hydrangeaMoundBase()
        b.position = SCNVector3(p.x + 0.35, 0.01, p.z + 1.25)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addHydShadow(on root: SCNNode) {
        if root.childNode(withName: "htHydShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHydShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let sh = GeometryKit3D.hydrangeaMoundShadow()
        sh.position = SCNVector3(p.x + 0.35, 0.005, p.z + 1.25)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishHydrangeaMoundMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
