import SceneKit
import UIKit

/// Soft HT RhododendronClump accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesRhododendronClumpLook3D {

    static func applyAll(on root: SCNNode) {
        addRhoBlooms(on: root)
        addRhoStems(on: root)
        addRhoLeaves(on: root)
        addRhoBees(on: root)
        addRhoDew(on: root)
        addRhoGrass(on: root)
        addRhoButterfly(on: root)
        addRhoStone(on: root)
        addRhoSoil(on: root)
        addRhoCloth(on: root)
        addRhoBase(on: root)
        addRhoShadow(on: root)
        polishRhododendronClumpMaterials(on: root)
    }

    private static func addRhoBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRhoBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRhoBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.rhododendronClumpBloom(index: i)
            b.position = SCNVector3(p.x + 0.9 + Float(i % 4) * 0.12, 0.25, p.z + -0.4 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRhoStems(on root: SCNNode) {
        if root.childNode(withName: "htRhoStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRhoStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let s = GeometryKit3D.rhododendronClumpStem(index: i)
            s.position = SCNVector3(p.x + 0.9 + Float(i % 4) * 0.12, 0.12, p.z + -0.4 + Float(i / 4) * 0.12)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addRhoLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRhoLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRhoLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.rhododendronClumpLeaf(index: i)
            l.position = SCNVector3(p.x + 0.85 + Float(i) * 0.12, 0.08, p.z + -0.45)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRhoBees(on root: SCNNode) {
        if root.childNode(withName: "htRhoBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRhoBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.rhododendronClumpBee(index: i)
            b.position = SCNVector3(p.x + 1.0 + Float(i) * 0.12, 0.4, p.z + -0.30000000000000004)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRhoDew(on root: SCNNode) {
        if root.childNode(withName: "htRhoDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRhoDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.rhododendronClumpDew(index: i)
            d.position = SCNVector3(p.x + 0.9500000000000001 + Float(i) * 0.08, 0.2, p.z + -0.35000000000000003)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRhoGrass(on root: SCNNode) {
        if root.childNode(withName: "htRhoGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRhoGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.rhododendronClumpGrass(index: i)
            g.position = SCNVector3(p.x + 0.8 + Float(i) * 0.1, 0.1, p.z + -0.5)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRhoButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRhoButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRhoButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.rhododendronClumpButterfly(index: i)
            b.position = SCNVector3(p.x + 1.05 + Float(i) * 0.2, 0.45, p.z + -0.25)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRhoStone(on root: SCNNode) {
        if root.childNode(withName: "htRhoStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRhoStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let s = GeometryKit3D.rhododendronClumpStone(index: i)
            s.position = SCNVector3(p.x + 0.75 + Float(i) * 0.18, 0.05, p.z + -0.25)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addRhoSoil(on root: SCNNode) {
        if root.childNode(withName: "htRhoSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRhoSoil"
        let p = WorldCoords3D.place(.forest)
        let s = GeometryKit3D.rhododendronClumpSoil()
        s.position = SCNVector3(p.x + 1.05, 0.03, p.z + -0.35000000000000003)
        group.addChildNode(s)
        root.addChildNode(group)
    }
    private static func addRhoCloth(on root: SCNNode) {
        if root.childNode(withName: "htRhoCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRhoCloth"
        let p = WorldCoords3D.place(.forest)
        let c = GeometryKit3D.rhododendronClumpCloth()
        c.position = SCNVector3(p.x + 1.05, 0.04, p.z + -0.35000000000000003)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addRhoBase(on root: SCNNode) {
        if root.childNode(withName: "htRhoBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRhoBase"
        let p = WorldCoords3D.place(.forest)
        let b = GeometryKit3D.rhododendronClumpBase()
        b.position = SCNVector3(p.x + 1.05, 0.01, p.z + -0.35000000000000003)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addRhoShadow(on root: SCNNode) {
        if root.childNode(withName: "htRhoShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRhoShadow"
        let p = WorldCoords3D.place(.forest)
        let sh = GeometryKit3D.rhododendronClumpShadow()
        sh.position = SCNVector3(p.x + 1.05, 0.005, p.z + -0.35000000000000003)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishRhododendronClumpMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
