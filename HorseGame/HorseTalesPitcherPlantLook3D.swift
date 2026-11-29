import SceneKit
import UIKit

/// Soft HT PitcherPlant accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesPitcherPlantLook3D {

    static func applyAll(on root: SCNNode) {
        addPplBlooms(on: root)
        addPplStems(on: root)
        addPplLeaves(on: root)
        addPplBees(on: root)
        addPplDew(on: root)
        addPplGrass(on: root)
        addPplButterfly(on: root)
        addPplStone(on: root)
        addPplSoil(on: root)
        addPplCloth(on: root)
        addPplBase(on: root)
        addPplShadow(on: root)
        polishPitcherPlantMaterials(on: root)
    }

    private static func addPplBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPplBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPplBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.pitcherPlantBloom(index: i)
            b.position = SCNVector3(p.x + -0.5 + Float(i % 4) * 0.12, 0.2, p.z + -0.35 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPplStems(on root: SCNNode) {
        if root.childNode(withName: "htPplStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPplStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.pitcherPlantStem(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i % 4) * 0.12, 0.1, p.z + -0.35 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPplLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPplLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPplLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.pitcherPlantLeaf(index: i)
            l.position = SCNVector3(p.x + -0.55 + Float(i) * 0.12, 0.23, p.z + -0.4)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPplBees(on root: SCNNode) {
        if root.childNode(withName: "htPplBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPplBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.pitcherPlantBee(index: i)
            b.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.3, p.z + -0.25)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPplDew(on root: SCNNode) {
        if root.childNode(withName: "htPplDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPplDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.pitcherPlantDew(index: i)
            d.position = SCNVector3(p.x + -0.45 + Float(i) * 0.08, 0.11, p.z + -0.3)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPplGrass(on root: SCNNode) {
        if root.childNode(withName: "htPplGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPplGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.pitcherPlantGrass(index: i)
            g.position = SCNVector3(p.x + -0.6 + Float(i) * 0.1, 0.22, p.z + -0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPplButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPplButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPplButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.pitcherPlantButterfly(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i) * 0.2, 0.36, p.z + -0.2)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPplStone(on root: SCNNode) {
        if root.childNode(withName: "htPplStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPplStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.pitcherPlantStone(index: i)
            st.position = SCNVector3(p.x + -0.65 + Float(i) * 0.18, 0.05, p.z + -0.2)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPplSoil(on root: SCNNode) {
        if root.childNode(withName: "htPplSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPplSoil"
        let p = WorldCoords3D.place(.beach)
        let so = GeometryKit3D.pitcherPlantSoil()
        so.position = SCNVector3(p.x + -0.35, 0.03, p.z + -0.3)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addPplCloth(on root: SCNNode) {
        if root.childNode(withName: "htPplCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPplCloth"
        let p = WorldCoords3D.place(.beach)
        let c = GeometryKit3D.pitcherPlantCloth()
        c.position = SCNVector3(p.x + -0.35, 0.04, p.z + -0.3)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addPplBase(on root: SCNNode) {
        if root.childNode(withName: "htPplBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPplBase"
        let p = WorldCoords3D.place(.beach)
        let b = GeometryKit3D.pitcherPlantBase()
        b.position = SCNVector3(p.x + -0.35, 0.01, p.z + -0.3)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addPplShadow(on root: SCNNode) {
        if root.childNode(withName: "htPplShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPplShadow"
        let p = WorldCoords3D.place(.beach)
        let sh = GeometryKit3D.pitcherPlantShadow()
        sh.position = SCNVector3(p.x + -0.35, 0.005, p.z + -0.3)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishPitcherPlantMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
