import SceneKit
import UIKit

/// Soft HT SoftNutmeg accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNutmegLook3D {

    static func applyAll(on root: SCNNode) {
        addNtgBlooms(on: root)
        addNtgStems(on: root)
        addNtgLeaves(on: root)
        addNtgBees(on: root)
        addNtgDew(on: root)
        addNtgGrass(on: root)
        addNtgButterfly(on: root)
        addNtgStone(on: root)
        addNtgSoil(on: root)
        addNtgCloth(on: root)
        addNtgBase(on: root)
        addNtgShadow(on: root)
        polishSoftNutmegMaterials(on: root)
    }

    private static func addNtgBlooms(on root: SCNNode) {
        if root.childNode(withName: "htNtgBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtgBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softNutmegBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNtgStems(on root: SCNNode) {
        if root.childNode(withName: "htNtgStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtgStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softNutmegStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNtgLeaves(on root: SCNNode) {
        if root.childNode(withName: "htNtgLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtgLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softNutmegLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addNtgBees(on root: SCNNode) {
        if root.childNode(withName: "htNtgBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtgBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softNutmegBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNtgDew(on root: SCNNode) {
        if root.childNode(withName: "htNtgDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtgDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softNutmegDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addNtgGrass(on root: SCNNode) {
        if root.childNode(withName: "htNtgGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtgGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softNutmegGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addNtgButterfly(on root: SCNNode) {
        if root.childNode(withName: "htNtgButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtgButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softNutmegButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNtgStone(on root: SCNNode) {
        if root.childNode(withName: "htNtgStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtgStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softNutmegStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNtgSoil(on root: SCNNode) {
        if root.childNode(withName: "htNtgSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtgSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNutmegSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNtgCloth(on root: SCNNode) {
        if root.childNode(withName: "htNtgCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtgCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNutmegCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNtgBase(on root: SCNNode) {
        if root.childNode(withName: "htNtgBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtgBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNutmegBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNtgShadow(on root: SCNNode) {
        if root.childNode(withName: "htNtgShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtgShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNutmegShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNutmegMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
