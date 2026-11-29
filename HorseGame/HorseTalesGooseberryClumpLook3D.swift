import SceneKit
import UIKit

/// Soft HT GooseberryClump accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesGooseberryClumpLook3D {

    static func applyAll(on root: SCNNode) {
        addGooBlooms(on: root)
        addGooStems(on: root)
        addGooLeaves(on: root)
        addGooBees(on: root)
        addGooDew(on: root)
        addGooGrass(on: root)
        addGooButterfly(on: root)
        addGooStone(on: root)
        addGooSoil(on: root)
        addGooCloth(on: root)
        addGooBase(on: root)
        addGooShadow(on: root)
        polishGooseberryClumpMaterials(on: root)
    }

    private static func addGooBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGooBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGooBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.gooseberryClumpBloom(index: i)
            b.position = SCNVector3(p.x + -0.4 + Float(i % 4) * 0.12, 0.25, p.z + 0.8 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGooStems(on root: SCNNode) {
        if root.childNode(withName: "htGooStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGooStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let s = GeometryKit3D.gooseberryClumpStem(index: i)
            s.position = SCNVector3(p.x + -0.4 + Float(i % 4) * 0.12, 0.125, p.z + 0.8 + Float(i / 4) * 0.12)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addGooLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGooLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGooLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.gooseberryClumpLeaf(index: i)
            l.position = SCNVector3(p.x + -0.45 + Float(i) * 0.12, 0.08, p.z + 0.75)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGooBees(on root: SCNNode) {
        if root.childNode(withName: "htGooBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGooBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.gooseberryClumpBee(index: i)
            b.position = SCNVector3(p.x + -0.30000000000000004 + Float(i) * 0.12, 0.37, p.z + 0.9)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGooDew(on root: SCNNode) {
        if root.childNode(withName: "htGooDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGooDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.gooseberryClumpDew(index: i)
            d.position = SCNVector3(p.x + -0.35000000000000003 + Float(i) * 0.08, 0.23, p.z + 0.8500000000000001)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGooGrass(on root: SCNNode) {
        if root.childNode(withName: "htGooGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGooGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.gooseberryClumpGrass(index: i)
            g.position = SCNVector3(p.x + -0.5 + Float(i) * 0.1, 0.1, p.z + 0.7000000000000001)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGooButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGooButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGooButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.gooseberryClumpButterfly(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.2, 0.43, p.z + 0.9500000000000001)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGooStone(on root: SCNNode) {
        if root.childNode(withName: "htGooStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGooStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let s = GeometryKit3D.gooseberryClumpStone(index: i)
            s.position = SCNVector3(p.x + -0.55 + Float(i) * 0.18, 0.05, p.z + 0.9500000000000001)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addGooSoil(on root: SCNNode) {
        if root.childNode(withName: "htGooSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGooSoil"
        let p = WorldCoords3D.place(.orchard)
        let s = GeometryKit3D.gooseberryClumpSoil()
        s.position = SCNVector3(p.x + -0.25, 0.03, p.z + 0.8500000000000001)
        group.addChildNode(s)
        root.addChildNode(group)
    }
    private static func addGooCloth(on root: SCNNode) {
        if root.childNode(withName: "htGooCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGooCloth"
        let p = WorldCoords3D.place(.orchard)
        let c = GeometryKit3D.gooseberryClumpCloth()
        c.position = SCNVector3(p.x + -0.25, 0.04, p.z + 0.8500000000000001)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addGooBase(on root: SCNNode) {
        if root.childNode(withName: "htGooBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGooBase"
        let p = WorldCoords3D.place(.orchard)
        let b = GeometryKit3D.gooseberryClumpBase()
        b.position = SCNVector3(p.x + -0.25, 0.01, p.z + 0.8500000000000001)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addGooShadow(on root: SCNNode) {
        if root.childNode(withName: "htGooShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGooShadow"
        let p = WorldCoords3D.place(.orchard)
        let sh = GeometryKit3D.gooseberryClumpShadow()
        sh.position = SCNVector3(p.x + -0.25, 0.005, p.z + 0.8500000000000001)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishGooseberryClumpMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
