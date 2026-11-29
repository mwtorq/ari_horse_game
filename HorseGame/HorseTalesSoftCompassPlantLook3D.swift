import SceneKit
import UIKit

/// Soft HT SoftCompassPlant accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCompassPlantLook3D {

    static func applyAll(on root: SCNNode) {
        addCpsBlooms(on: root)
        addCpsStems(on: root)
        addCpsLeaves(on: root)
        addCpsBees(on: root)
        addCpsDew(on: root)
        addCpsGrass(on: root)
        addCpsButterfly(on: root)
        addCpsStone(on: root)
        addCpsSoil(on: root)
        addCpsCloth(on: root)
        addCpsBase(on: root)
        addCpsShadow(on: root)
        polishSoftCompassPlantMaterials(on: root)
    }

    private static func addCpsBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCpsBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpsBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCompassPlantBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCpsStems(on root: SCNNode) {
        if root.childNode(withName: "htCpsStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpsStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCompassPlantStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCpsLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCpsLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpsLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCompassPlantLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCpsBees(on root: SCNNode) {
        if root.childNode(withName: "htCpsBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpsBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCompassPlantBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCpsDew(on root: SCNNode) {
        if root.childNode(withName: "htCpsDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpsDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCompassPlantDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCpsGrass(on root: SCNNode) {
        if root.childNode(withName: "htCpsGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpsGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCompassPlantGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCpsButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCpsButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpsButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCompassPlantButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCpsStone(on root: SCNNode) {
        if root.childNode(withName: "htCpsStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpsStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCompassPlantStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCpsSoil(on root: SCNNode) {
        if root.childNode(withName: "htCpsSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpsSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCompassPlantSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCpsCloth(on root: SCNNode) {
        if root.childNode(withName: "htCpsCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpsCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCompassPlantCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCpsBase(on root: SCNNode) {
        if root.childNode(withName: "htCpsBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpsBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCompassPlantBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCpsShadow(on root: SCNNode) {
        if root.childNode(withName: "htCpsShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpsShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCompassPlantShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCompassPlantMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
