import SceneKit
import UIKit

/// Soft HT CamelliaPot accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesCamelliaPotLook3D {

    static func applyAll(on root: SCNNode) {
        addCamBlooms(on: root)
        addCamStems(on: root)
        addCamLeaves(on: root)
        addCamBees(on: root)
        addCamDew(on: root)
        addCamGrass(on: root)
        addCamButterfly(on: root)
        addCamStone(on: root)
        addCamSoil(on: root)
        addCamCloth(on: root)
        addCamBase(on: root)
        addCamShadow(on: root)
        polishCamelliaPotMaterials(on: root)
    }

    private static func addCamBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCamBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCamBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.camelliaPotBloom(index: i)
            b.position = SCNVector3(p.x + 0.5 + Float(i % 4) * 0.12, 0.22, p.z + -0.7 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCamStems(on root: SCNNode) {
        if root.childNode(withName: "htCamStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCamStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let s = GeometryKit3D.camelliaPotStem(index: i)
            s.position = SCNVector3(p.x + 0.5 + Float(i % 4) * 0.12, 0.1, p.z + -0.7 + Float(i / 4) * 0.12)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addCamLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCamLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCamLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.camelliaPotLeaf(index: i)
            l.position = SCNVector3(p.x + 0.45 + Float(i) * 0.12, 0.08, p.z + -0.75)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCamBees(on root: SCNNode) {
        if root.childNode(withName: "htCamBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCamBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.camelliaPotBee(index: i)
            b.position = SCNVector3(p.x + 0.6 + Float(i) * 0.12, 0.36, p.z + -0.6)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCamDew(on root: SCNNode) {
        if root.childNode(withName: "htCamDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCamDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.camelliaPotDew(index: i)
            d.position = SCNVector3(p.x + 0.55 + Float(i) * 0.08, 0.18, p.z + -0.6499999999999999)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCamGrass(on root: SCNNode) {
        if root.childNode(withName: "htCamGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCamGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.camelliaPotGrass(index: i)
            g.position = SCNVector3(p.x + 0.4 + Float(i) * 0.1, 0.1, p.z + -0.7999999999999999)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCamButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCamButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCamButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.camelliaPotButterfly(index: i)
            b.position = SCNVector3(p.x + 0.65 + Float(i) * 0.2, 0.42, p.z + -0.5499999999999999)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCamStone(on root: SCNNode) {
        if root.childNode(withName: "htCamStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCamStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let s = GeometryKit3D.camelliaPotStone(index: i)
            s.position = SCNVector3(p.x + 0.35 + Float(i) * 0.18, 0.05, p.z + -0.5499999999999999)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addCamSoil(on root: SCNNode) {
        if root.childNode(withName: "htCamSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCamSoil"
        let p = WorldCoords3D.place(.house)
        let s = GeometryKit3D.camelliaPotSoil()
        s.position = SCNVector3(p.x + 0.65, 0.03, p.z + -0.6499999999999999)
        group.addChildNode(s)
        root.addChildNode(group)
    }
    private static func addCamCloth(on root: SCNNode) {
        if root.childNode(withName: "htCamCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCamCloth"
        let p = WorldCoords3D.place(.house)
        let c = GeometryKit3D.camelliaPotCloth()
        c.position = SCNVector3(p.x + 0.65, 0.04, p.z + -0.6499999999999999)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addCamBase(on root: SCNNode) {
        if root.childNode(withName: "htCamBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCamBase"
        let p = WorldCoords3D.place(.house)
        let b = GeometryKit3D.camelliaPotBase()
        b.position = SCNVector3(p.x + 0.65, 0.01, p.z + -0.6499999999999999)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addCamShadow(on root: SCNNode) {
        if root.childNode(withName: "htCamShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCamShadow"
        let p = WorldCoords3D.place(.house)
        let sh = GeometryKit3D.camelliaPotShadow()
        sh.position = SCNVector3(p.x + 0.65, 0.005, p.z + -0.6499999999999999)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishCamelliaPotMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
