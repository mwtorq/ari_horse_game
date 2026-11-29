import SceneKit
import UIKit

/// Soft HT PoppyField accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesPoppyFieldLook3D {

    static func applyAll(on root: SCNNode) {
        addPoppyBlooms(on: root)
        addPoppyStems(on: root)
        addPoppyLeaves(on: root)
        addPoppyBees(on: root)
        addPoppyDew(on: root)
        addPoppyGrass(on: root)
        addPoppyButterfly(on: root)
        addPoppyStone(on: root)
        addPoppySoil(on: root)
        addPoppyCloth(on: root)
        addPoppyBase(on: root)
        addPoppyShadow(on: root)
        polishPoppyFieldMaterials(on: root)
    }

    private static func addPoppyBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPoppyBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPoppyBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.poppyFieldBloom(index: i)
            b.position = SCNVector3(p.x + 1.0 + Float(i % 4) * 0.12, 0.22, p.z + 0.8 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPoppyStems(on root: SCNNode) {
        if root.childNode(withName: "htPoppyStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPoppyStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let s = GeometryKit3D.poppyFieldStem(index: i)
            s.position = SCNVector3(p.x + 1.0 + Float(i % 4) * 0.12, 0.1, p.z + 0.8 + Float(i / 4) * 0.12)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addPoppyLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPoppyLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPoppyLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.poppyFieldLeaf(index: i)
            l.position = SCNVector3(p.x + 0.95 + Float(i) * 0.12, 0.08, p.z + 0.75)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPoppyBees(on root: SCNNode) {
        if root.childNode(withName: "htPoppyBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPoppyBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.poppyFieldBee(index: i)
            b.position = SCNVector3(p.x + 1.1 + Float(i) * 0.12, 0.35, p.z + 0.9)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPoppyDew(on root: SCNNode) {
        if root.childNode(withName: "htPoppyDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPoppyDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.poppyFieldDew(index: i)
            d.position = SCNVector3(p.x + 1.05 + Float(i) * 0.08, 0.2, p.z + 0.85)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPoppyGrass(on root: SCNNode) {
        if root.childNode(withName: "htPoppyGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPoppyGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.poppyFieldGrass(index: i)
            g.position = SCNVector3(p.x + 0.9 + Float(i) * 0.1, 0.1, p.z + 0.7)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPoppyButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPoppyButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPoppyButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.poppyFieldButterfly(index: i)
            b.position = SCNVector3(p.x + 1.15 + Float(i) * 0.2, 0.4, p.z + 0.95)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPoppyStone(on root: SCNNode) {
        if root.childNode(withName: "htPoppyStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPoppyStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let s = GeometryKit3D.poppyFieldStone(index: i)
            s.position = SCNVector3(p.x + 0.85 + Float(i) * 0.18, 0.05, p.z + 0.95)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addPoppySoil(on root: SCNNode) {
        if root.childNode(withName: "htPoppySoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPoppySoil"
        let p = WorldCoords3D.place(.pasture)
        let s = GeometryKit3D.poppyFieldSoil()
        s.position = SCNVector3(p.x + 1.15, 0.03, p.z + 0.85)
        group.addChildNode(s)
        root.addChildNode(group)
    }
    private static func addPoppyCloth(on root: SCNNode) {
        if root.childNode(withName: "htPoppyCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPoppyCloth"
        let p = WorldCoords3D.place(.pasture)
        let c = GeometryKit3D.poppyFieldCloth()
        c.position = SCNVector3(p.x + 1.15, 0.04, p.z + 0.85)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addPoppyBase(on root: SCNNode) {
        if root.childNode(withName: "htPoppyBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPoppyBase"
        let p = WorldCoords3D.place(.pasture)
        let b = GeometryKit3D.poppyFieldBase()
        b.position = SCNVector3(p.x + 1.15, 0.01, p.z + 0.85)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addPoppyShadow(on root: SCNNode) {
        if root.childNode(withName: "htPoppyShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPoppyShadow"
        let p = WorldCoords3D.place(.pasture)
        let sh = GeometryKit3D.poppyFieldShadow()
        sh.position = SCNVector3(p.x + 1.15, 0.005, p.z + 0.85)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishPoppyFieldMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
