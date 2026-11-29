import SceneKit
import UIKit

/// Soft HT ObedientPlant accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesObedientPlantLook3D {

    static func applyAll(on root: SCNNode) {
        addObpBlooms(on: root)
        addObpStems(on: root)
        addObpLeaves(on: root)
        addObpBees(on: root)
        addObpDew(on: root)
        addObpGrass(on: root)
        addObpButterfly(on: root)
        addObpStone(on: root)
        addObpSoil(on: root)
        addObpCloth(on: root)
        addObpBase(on: root)
        addObpShadow(on: root)
        polishObedientPlantMaterials(on: root)
    }

    private static func addObpBlooms(on root: SCNNode) {
        if root.childNode(withName: "htObpBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htObpBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.obedientPlantBloom(index: i)
            b.position = SCNVector3(p.x + 0.65 + Float(i % 4) * 0.12, 0.22, p.z + -0.4 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addObpStems(on root: SCNNode) {
        if root.childNode(withName: "htObpStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htObpStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.obedientPlantStem(index: i)
            st.position = SCNVector3(p.x + 0.65 + Float(i % 4) * 0.12, 0.11, p.z + -0.4 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addObpLeaves(on root: SCNNode) {
        if root.childNode(withName: "htObpLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htObpLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.obedientPlantLeaf(index: i)
            l.position = SCNVector3(p.x + 0.6 + Float(i) * 0.12, 0.25, p.z + -0.45)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addObpBees(on root: SCNNode) {
        if root.childNode(withName: "htObpBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htObpBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.obedientPlantBee(index: i)
            b.position = SCNVector3(p.x + 0.75 + Float(i) * 0.12, 0.32, p.z + -0.3)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addObpDew(on root: SCNNode) {
        if root.childNode(withName: "htObpDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htObpDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.obedientPlantDew(index: i)
            d.position = SCNVector3(p.x + 0.7 + Float(i) * 0.08, 0.12, p.z + -0.35)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addObpGrass(on root: SCNNode) {
        if root.childNode(withName: "htObpGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htObpGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.obedientPlantGrass(index: i)
            g.position = SCNVector3(p.x + 0.55 + Float(i) * 0.1, 0.24, p.z + -0.5)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addObpButterfly(on root: SCNNode) {
        if root.childNode(withName: "htObpButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htObpButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.obedientPlantButterfly(index: i)
            b.position = SCNVector3(p.x + 0.8 + Float(i) * 0.2, 0.38, p.z + -0.25)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addObpStone(on root: SCNNode) {
        if root.childNode(withName: "htObpStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htObpStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.obedientPlantStone(index: i)
            st.position = SCNVector3(p.x + 0.5 + Float(i) * 0.18, 0.05, p.z + -0.25)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addObpSoil(on root: SCNNode) {
        if root.childNode(withName: "htObpSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htObpSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let so = GeometryKit3D.obedientPlantSoil()
        so.position = SCNVector3(p.x + 0.8, 0.03, p.z + -0.35)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addObpCloth(on root: SCNNode) {
        if root.childNode(withName: "htObpCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htObpCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let c = GeometryKit3D.obedientPlantCloth()
        c.position = SCNVector3(p.x + 0.8, 0.04, p.z + -0.35)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addObpBase(on root: SCNNode) {
        if root.childNode(withName: "htObpBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htObpBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let b = GeometryKit3D.obedientPlantBase()
        b.position = SCNVector3(p.x + 0.8, 0.01, p.z + -0.35)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addObpShadow(on root: SCNNode) {
        if root.childNode(withName: "htObpShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htObpShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let sh = GeometryKit3D.obedientPlantShadow()
        sh.position = SCNVector3(p.x + 0.8, 0.005, p.z + -0.35)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishObedientPlantMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
