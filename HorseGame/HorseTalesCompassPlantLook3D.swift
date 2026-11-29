import SceneKit
import UIKit

/// Soft HT CompassPlant accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesCompassPlantLook3D {

    static func applyAll(on root: SCNNode) {
        addCmpBlooms(on: root)
        addCmpStems(on: root)
        addCmpLeaves(on: root)
        addCmpBees(on: root)
        addCmpDew(on: root)
        addCmpGrass(on: root)
        addCmpButterfly(on: root)
        addCmpStone(on: root)
        addCmpSoil(on: root)
        addCmpCloth(on: root)
        addCmpBase(on: root)
        addCmpShadow(on: root)
        polishCompassPlantMaterials(on: root)
    }

    private static func addCmpBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCmpBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmpBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.compassPlantBloom(index: i)
            b.position = SCNVector3(p.x + 0.7 + Float(i % 4) * 0.12, 0.3, p.z + -0.45 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCmpStems(on root: SCNNode) {
        if root.childNode(withName: "htCmpStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmpStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.compassPlantStem(index: i)
            st.position = SCNVector3(p.x + 0.7 + Float(i % 4) * 0.12, 0.15, p.z + -0.45 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCmpLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCmpLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmpLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.compassPlantLeaf(index: i)
            l.position = SCNVector3(p.x + 0.65 + Float(i) * 0.12, 0.33, p.z + -0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCmpBees(on root: SCNNode) {
        if root.childNode(withName: "htCmpBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmpBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.compassPlantBee(index: i)
            b.position = SCNVector3(p.x + 0.8 + Float(i) * 0.12, 0.4, p.z + -0.35)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCmpDew(on root: SCNNode) {
        if root.childNode(withName: "htCmpDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmpDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.compassPlantDew(index: i)
            d.position = SCNVector3(p.x + 0.75 + Float(i) * 0.08, 0.16, p.z + -0.4)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCmpGrass(on root: SCNNode) {
        if root.childNode(withName: "htCmpGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmpGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.compassPlantGrass(index: i)
            g.position = SCNVector3(p.x + 0.6 + Float(i) * 0.1, 0.32, p.z + -0.55)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCmpButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCmpButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmpButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.compassPlantButterfly(index: i)
            b.position = SCNVector3(p.x + 0.85 + Float(i) * 0.2, 0.46, p.z + -0.3)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCmpStone(on root: SCNNode) {
        if root.childNode(withName: "htCmpStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmpStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.compassPlantStone(index: i)
            st.position = SCNVector3(p.x + 0.55 + Float(i) * 0.18, 0.05, p.z + -0.3)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCmpSoil(on root: SCNNode) {
        if root.childNode(withName: "htCmpSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmpSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let so = GeometryKit3D.compassPlantSoil()
        so.position = SCNVector3(p.x + 0.85, 0.03, p.z + -0.4)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addCmpCloth(on root: SCNNode) {
        if root.childNode(withName: "htCmpCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmpCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let c = GeometryKit3D.compassPlantCloth()
        c.position = SCNVector3(p.x + 0.85, 0.04, p.z + -0.4)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addCmpBase(on root: SCNNode) {
        if root.childNode(withName: "htCmpBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmpBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let b = GeometryKit3D.compassPlantBase()
        b.position = SCNVector3(p.x + 0.85, 0.01, p.z + -0.4)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addCmpShadow(on root: SCNNode) {
        if root.childNode(withName: "htCmpShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmpShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let sh = GeometryKit3D.compassPlantShadow()
        sh.position = SCNVector3(p.x + 0.85, 0.005, p.z + -0.4)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishCompassPlantMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
