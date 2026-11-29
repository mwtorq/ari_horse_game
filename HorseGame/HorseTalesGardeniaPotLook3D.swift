import SceneKit
import UIKit

/// Soft HT GardeniaPot accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesGardeniaPotLook3D {

    static func applyAll(on root: SCNNode) {
        addGarBlooms(on: root)
        addGarStems(on: root)
        addGarLeaves(on: root)
        addGarBees(on: root)
        addGarDew(on: root)
        addGarGrass(on: root)
        addGarButterfly(on: root)
        addGarStone(on: root)
        addGarSoil(on: root)
        addGarCloth(on: root)
        addGarBase(on: root)
        addGarShadow(on: root)
        polishGardeniaPotMaterials(on: root)
    }

    private static func addGarBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGarBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGarBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.gardeniaPotBloom(index: i)
            b.position = SCNVector3(p.x + -0.3 + Float(i % 4) * 0.12, 0.22, p.z + 0.85 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGarStems(on root: SCNNode) {
        if root.childNode(withName: "htGarStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGarStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let s = GeometryKit3D.gardeniaPotStem(index: i)
            s.position = SCNVector3(p.x + -0.3 + Float(i % 4) * 0.12, 0.1, p.z + 0.85 + Float(i / 4) * 0.12)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addGarLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGarLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGarLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.gardeniaPotLeaf(index: i)
            l.position = SCNVector3(p.x + -0.35 + Float(i) * 0.12, 0.08, p.z + 0.7999999999999999)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGarBees(on root: SCNNode) {
        if root.childNode(withName: "htGarBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGarBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.gardeniaPotBee(index: i)
            b.position = SCNVector3(p.x + -0.19999999999999998 + Float(i) * 0.12, 0.36, p.z + 0.95)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGarDew(on root: SCNNode) {
        if root.childNode(withName: "htGarDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGarDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.gardeniaPotDew(index: i)
            d.position = SCNVector3(p.x + -0.25 + Float(i) * 0.08, 0.18, p.z + 0.9)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGarGrass(on root: SCNNode) {
        if root.childNode(withName: "htGarGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGarGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.gardeniaPotGrass(index: i)
            g.position = SCNVector3(p.x + -0.4 + Float(i) * 0.1, 0.1, p.z + 0.75)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGarButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGarButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGarButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.gardeniaPotButterfly(index: i)
            b.position = SCNVector3(p.x + -0.15 + Float(i) * 0.2, 0.42, p.z + 1.0)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGarStone(on root: SCNNode) {
        if root.childNode(withName: "htGarStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGarStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let s = GeometryKit3D.gardeniaPotStone(index: i)
            s.position = SCNVector3(p.x + -0.44999999999999996 + Float(i) * 0.18, 0.05, p.z + 1.0)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addGarSoil(on root: SCNNode) {
        if root.childNode(withName: "htGarSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGarSoil"
        let p = WorldCoords3D.place(.house)
        let s = GeometryKit3D.gardeniaPotSoil()
        s.position = SCNVector3(p.x + -0.15, 0.03, p.z + 0.9)
        group.addChildNode(s)
        root.addChildNode(group)
    }
    private static func addGarCloth(on root: SCNNode) {
        if root.childNode(withName: "htGarCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGarCloth"
        let p = WorldCoords3D.place(.house)
        let c = GeometryKit3D.gardeniaPotCloth()
        c.position = SCNVector3(p.x + -0.15, 0.04, p.z + 0.9)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addGarBase(on root: SCNNode) {
        if root.childNode(withName: "htGarBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGarBase"
        let p = WorldCoords3D.place(.house)
        let b = GeometryKit3D.gardeniaPotBase()
        b.position = SCNVector3(p.x + -0.15, 0.01, p.z + 0.9)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addGarShadow(on root: SCNNode) {
        if root.childNode(withName: "htGarShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGarShadow"
        let p = WorldCoords3D.place(.house)
        let sh = GeometryKit3D.gardeniaPotShadow()
        sh.position = SCNVector3(p.x + -0.15, 0.005, p.z + 0.9)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishGardeniaPotMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
