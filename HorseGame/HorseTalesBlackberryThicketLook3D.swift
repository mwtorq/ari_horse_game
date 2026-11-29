import SceneKit
import UIKit

/// Soft HT BlackberryThicket accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesBlackberryThicketLook3D {

    static func applyAll(on root: SCNNode) {
        addBlaBlooms(on: root)
        addBlaStems(on: root)
        addBlaLeaves(on: root)
        addBlaBees(on: root)
        addBlaDew(on: root)
        addBlaGrass(on: root)
        addBlaButterfly(on: root)
        addBlaStone(on: root)
        addBlaSoil(on: root)
        addBlaCloth(on: root)
        addBlaBase(on: root)
        addBlaShadow(on: root)
        polishBlackberryThicketMaterials(on: root)
    }

    private static func addBlaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBlaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlaBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.blackberryThicketBloom(index: i)
            b.position = SCNVector3(p.x + 0.9 + Float(i % 4) * 0.12, 0.32, p.z + 1.0 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBlaStems(on root: SCNNode) {
        if root.childNode(withName: "htBlaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlaStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let s = GeometryKit3D.blackberryThicketStem(index: i)
            s.position = SCNVector3(p.x + 0.9 + Float(i % 4) * 0.12, 0.16, p.z + 1.0 + Float(i / 4) * 0.12)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addBlaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBlaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlaLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.blackberryThicketLeaf(index: i)
            l.position = SCNVector3(p.x + 0.85 + Float(i) * 0.12, 0.08, p.z + 0.95)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBlaBees(on root: SCNNode) {
        if root.childNode(withName: "htBlaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlaBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.blackberryThicketBee(index: i)
            b.position = SCNVector3(p.x + 1.0 + Float(i) * 0.12, 0.44, p.z + 1.1)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBlaDew(on root: SCNNode) {
        if root.childNode(withName: "htBlaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlaDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.blackberryThicketDew(index: i)
            d.position = SCNVector3(p.x + 0.9500000000000001 + Float(i) * 0.08, 0.3, p.z + 1.05)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBlaGrass(on root: SCNNode) {
        if root.childNode(withName: "htBlaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlaGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.blackberryThicketGrass(index: i)
            g.position = SCNVector3(p.x + 0.8 + Float(i) * 0.1, 0.1, p.z + 0.9)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBlaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBlaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlaButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.blackberryThicketButterfly(index: i)
            b.position = SCNVector3(p.x + 1.05 + Float(i) * 0.2, 0.5, p.z + 1.15)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBlaStone(on root: SCNNode) {
        if root.childNode(withName: "htBlaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlaStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let s = GeometryKit3D.blackberryThicketStone(index: i)
            s.position = SCNVector3(p.x + 0.75 + Float(i) * 0.18, 0.05, p.z + 1.15)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addBlaSoil(on root: SCNNode) {
        if root.childNode(withName: "htBlaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlaSoil"
        let p = WorldCoords3D.place(.pasture)
        let s = GeometryKit3D.blackberryThicketSoil()
        s.position = SCNVector3(p.x + 1.05, 0.03, p.z + 1.05)
        group.addChildNode(s)
        root.addChildNode(group)
    }
    private static func addBlaCloth(on root: SCNNode) {
        if root.childNode(withName: "htBlaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlaCloth"
        let p = WorldCoords3D.place(.pasture)
        let c = GeometryKit3D.blackberryThicketCloth()
        c.position = SCNVector3(p.x + 1.05, 0.04, p.z + 1.05)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addBlaBase(on root: SCNNode) {
        if root.childNode(withName: "htBlaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlaBase"
        let p = WorldCoords3D.place(.pasture)
        let b = GeometryKit3D.blackberryThicketBase()
        b.position = SCNVector3(p.x + 1.05, 0.01, p.z + 1.05)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addBlaShadow(on root: SCNNode) {
        if root.childNode(withName: "htBlaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlaShadow"
        let p = WorldCoords3D.place(.pasture)
        let sh = GeometryKit3D.blackberryThicketShadow()
        sh.position = SCNVector3(p.x + 1.05, 0.005, p.z + 1.05)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishBlackberryThicketMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
