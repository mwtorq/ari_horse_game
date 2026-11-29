import SceneKit
import UIKit

/// Soft HT LichenRock accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesLichenRockLook3D {

    static func applyAll(on root: SCNNode) {
        addLicBlooms(on: root)
        addLicStems(on: root)
        addLicLeaves(on: root)
        addLicBees(on: root)
        addLicDew(on: root)
        addLicGrass(on: root)
        addLicButterfly(on: root)
        addLicStone(on: root)
        addLicSoil(on: root)
        addLicCloth(on: root)
        addLicBase(on: root)
        addLicShadow(on: root)
        polishLichenRockMaterials(on: root)
    }

    private static func addLicBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLicBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLicBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.lichenRockBloom(index: i)
            b.position = SCNVector3(p.x + -0.8 + Float(i % 4) * 0.12, 0.08, p.z + 0.9 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLicStems(on root: SCNNode) {
        if root.childNode(withName: "htLicStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLicStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let s = GeometryKit3D.lichenRockStem(index: i)
            s.position = SCNVector3(p.x + -0.8 + Float(i % 4) * 0.12, 0.04, p.z + 0.9 + Float(i / 4) * 0.12)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addLicLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLicLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLicLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.lichenRockLeaf(index: i)
            l.position = SCNVector3(p.x + -0.8500000000000001 + Float(i) * 0.12, 0.08, p.z + 0.85)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLicBees(on root: SCNNode) {
        if root.childNode(withName: "htLicBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLicBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.lichenRockBee(index: i)
            b.position = SCNVector3(p.x + -0.7000000000000001 + Float(i) * 0.12, 0.2, p.z + 1.0)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLicDew(on root: SCNNode) {
        if root.childNode(withName: "htLicDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLicDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.lichenRockDew(index: i)
            d.position = SCNVector3(p.x + -0.75 + Float(i) * 0.08, 0.06, p.z + 0.9500000000000001)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLicGrass(on root: SCNNode) {
        if root.childNode(withName: "htLicGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLicGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.lichenRockGrass(index: i)
            g.position = SCNVector3(p.x + -0.9 + Float(i) * 0.1, 0.1, p.z + 0.8)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLicButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLicButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLicButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.lichenRockButterfly(index: i)
            b.position = SCNVector3(p.x + -0.65 + Float(i) * 0.2, 0.26, p.z + 1.05)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLicStone(on root: SCNNode) {
        if root.childNode(withName: "htLicStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLicStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let s = GeometryKit3D.lichenRockStone(index: i)
            s.position = SCNVector3(p.x + -0.9500000000000001 + Float(i) * 0.18, 0.05, p.z + 1.05)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addLicSoil(on root: SCNNode) {
        if root.childNode(withName: "htLicSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLicSoil"
        let p = WorldCoords3D.place(.pasture)
        let s = GeometryKit3D.lichenRockSoil()
        s.position = SCNVector3(p.x + -0.65, 0.03, p.z + 0.9500000000000001)
        group.addChildNode(s)
        root.addChildNode(group)
    }
    private static func addLicCloth(on root: SCNNode) {
        if root.childNode(withName: "htLicCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLicCloth"
        let p = WorldCoords3D.place(.pasture)
        let c = GeometryKit3D.lichenRockCloth()
        c.position = SCNVector3(p.x + -0.65, 0.04, p.z + 0.9500000000000001)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addLicBase(on root: SCNNode) {
        if root.childNode(withName: "htLicBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLicBase"
        let p = WorldCoords3D.place(.pasture)
        let b = GeometryKit3D.lichenRockBase()
        b.position = SCNVector3(p.x + -0.65, 0.01, p.z + 0.9500000000000001)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addLicShadow(on root: SCNNode) {
        if root.childNode(withName: "htLicShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLicShadow"
        let p = WorldCoords3D.place(.pasture)
        let sh = GeometryKit3D.lichenRockShadow()
        sh.position = SCNVector3(p.x + -0.65, 0.005, p.z + 0.9500000000000001)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishLichenRockMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
