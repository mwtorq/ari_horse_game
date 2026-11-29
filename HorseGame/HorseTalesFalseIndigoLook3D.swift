import SceneKit
import UIKit

/// Soft HT FalseIndigo accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesFalseIndigoLook3D {

    static func applyAll(on root: SCNNode) {
        addFidBlooms(on: root)
        addFidStems(on: root)
        addFidLeaves(on: root)
        addFidBees(on: root)
        addFidDew(on: root)
        addFidGrass(on: root)
        addFidButterfly(on: root)
        addFidStone(on: root)
        addFidSoil(on: root)
        addFidCloth(on: root)
        addFidBase(on: root)
        addFidShadow(on: root)
        polishFalseIndigoMaterials(on: root)
    }

    private static func addFidBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFidBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFidBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.falseIndigoBloom(index: i)
            b.position = SCNVector3(p.x + -0.5 + Float(i % 4) * 0.12, 0.22, p.z + -0.4 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFidStems(on root: SCNNode) {
        if root.childNode(withName: "htFidStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFidStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.falseIndigoStem(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i % 4) * 0.12, 0.11, p.z + -0.4 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFidLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFidLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFidLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.falseIndigoLeaf(index: i)
            l.position = SCNVector3(p.x + -0.55 + Float(i) * 0.12, 0.25, p.z + -0.45)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFidBees(on root: SCNNode) {
        if root.childNode(withName: "htFidBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFidBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.falseIndigoBee(index: i)
            b.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.32, p.z + -0.3)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFidDew(on root: SCNNode) {
        if root.childNode(withName: "htFidDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFidDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.falseIndigoDew(index: i)
            d.position = SCNVector3(p.x + -0.45 + Float(i) * 0.08, 0.12, p.z + -0.35)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFidGrass(on root: SCNNode) {
        if root.childNode(withName: "htFidGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFidGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.falseIndigoGrass(index: i)
            g.position = SCNVector3(p.x + -0.6 + Float(i) * 0.1, 0.24, p.z + -0.5)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFidButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFidButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFidButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.falseIndigoButterfly(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i) * 0.2, 0.38, p.z + -0.25)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFidStone(on root: SCNNode) {
        if root.childNode(withName: "htFidStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFidStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.falseIndigoStone(index: i)
            st.position = SCNVector3(p.x + -0.65 + Float(i) * 0.18, 0.05, p.z + -0.25)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFidSoil(on root: SCNNode) {
        if root.childNode(withName: "htFidSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFidSoil"
        let p = WorldCoords3D.place(.pasture)
        let so = GeometryKit3D.falseIndigoSoil()
        so.position = SCNVector3(p.x + -0.35, 0.03, p.z + -0.35)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addFidCloth(on root: SCNNode) {
        if root.childNode(withName: "htFidCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFidCloth"
        let p = WorldCoords3D.place(.pasture)
        let c = GeometryKit3D.falseIndigoCloth()
        c.position = SCNVector3(p.x + -0.35, 0.04, p.z + -0.35)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addFidBase(on root: SCNNode) {
        if root.childNode(withName: "htFidBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFidBase"
        let p = WorldCoords3D.place(.pasture)
        let b = GeometryKit3D.falseIndigoBase()
        b.position = SCNVector3(p.x + -0.35, 0.01, p.z + -0.35)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addFidShadow(on root: SCNNode) {
        if root.childNode(withName: "htFidShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFidShadow"
        let p = WorldCoords3D.place(.pasture)
        let sh = GeometryKit3D.falseIndigoShadow()
        sh.position = SCNVector3(p.x + -0.35, 0.005, p.z + -0.35)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishFalseIndigoMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
