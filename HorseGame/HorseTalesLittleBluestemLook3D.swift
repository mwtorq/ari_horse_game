import SceneKit
import UIKit

/// Soft HT LittleBluestem accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesLittleBluestemLook3D {

    static func applyAll(on root: SCNNode) {
        addLblBlooms(on: root)
        addLblStems(on: root)
        addLblLeaves(on: root)
        addLblBees(on: root)
        addLblDew(on: root)
        addLblGrass(on: root)
        addLblButterfly(on: root)
        addLblStone(on: root)
        addLblSoil(on: root)
        addLblCloth(on: root)
        addLblBase(on: root)
        addLblShadow(on: root)
        polishLittleBluestemMaterials(on: root)
    }

    private static func addLblBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLblBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLblBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.littleBluestemBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.22, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLblStems(on root: SCNNode) {
        if root.childNode(withName: "htLblStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLblStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.littleBluestemStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.11, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLblLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLblLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLblLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.littleBluestemLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.25, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLblBees(on root: SCNNode) {
        if root.childNode(withName: "htLblBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLblBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.littleBluestemBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.32, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLblDew(on root: SCNNode) {
        if root.childNode(withName: "htLblDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLblDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.littleBluestemDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.12, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLblGrass(on root: SCNNode) {
        if root.childNode(withName: "htLblGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLblGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.littleBluestemGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.24, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLblButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLblButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLblButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.littleBluestemButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.38, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLblStone(on root: SCNNode) {
        if root.childNode(withName: "htLblStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLblStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.littleBluestemStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLblSoil(on root: SCNNode) {
        if root.childNode(withName: "htLblSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLblSoil"
        let p = WorldCoords3D.place(.pasture)
        let so = GeometryKit3D.littleBluestemSoil()
        so.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addLblCloth(on root: SCNNode) {
        if root.childNode(withName: "htLblCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLblCloth"
        let p = WorldCoords3D.place(.pasture)
        let c = GeometryKit3D.littleBluestemCloth()
        c.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addLblBase(on root: SCNNode) {
        if root.childNode(withName: "htLblBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLblBase"
        let p = WorldCoords3D.place(.pasture)
        let b = GeometryKit3D.littleBluestemBase()
        b.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addLblShadow(on root: SCNNode) {
        if root.childNode(withName: "htLblShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLblShadow"
        let p = WorldCoords3D.place(.pasture)
        let sh = GeometryKit3D.littleBluestemShadow()
        sh.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishLittleBluestemMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
