import SceneKit
import UIKit

/// Soft HT SoftHorseradish accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHorseradishLook3D {

    static func applyAll(on root: SCNNode) {
        addHrsBlooms(on: root)
        addHrsStems(on: root)
        addHrsLeaves(on: root)
        addHrsBees(on: root)
        addHrsDew(on: root)
        addHrsGrass(on: root)
        addHrsButterfly(on: root)
        addHrsStone(on: root)
        addHrsSoil(on: root)
        addHrsCloth(on: root)
        addHrsBase(on: root)
        addHrsShadow(on: root)
        polishSoftHorseradishMaterials(on: root)
    }

    private static func addHrsBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHrsBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHrsBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softHorseradishBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHrsStems(on root: SCNNode) {
        if root.childNode(withName: "htHrsStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHrsStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softHorseradishStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHrsLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHrsLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHrsLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softHorseradishLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHrsBees(on root: SCNNode) {
        if root.childNode(withName: "htHrsBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHrsBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softHorseradishBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHrsDew(on root: SCNNode) {
        if root.childNode(withName: "htHrsDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHrsDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softHorseradishDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHrsGrass(on root: SCNNode) {
        if root.childNode(withName: "htHrsGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHrsGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softHorseradishGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHrsButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHrsButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHrsButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softHorseradishButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHrsStone(on root: SCNNode) {
        if root.childNode(withName: "htHrsStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHrsStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softHorseradishStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHrsSoil(on root: SCNNode) {
        if root.childNode(withName: "htHrsSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHrsSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHorseradishSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHrsCloth(on root: SCNNode) {
        if root.childNode(withName: "htHrsCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHrsCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHorseradishCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHrsBase(on root: SCNNode) {
        if root.childNode(withName: "htHrsBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHrsBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHorseradishBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHrsShadow(on root: SCNNode) {
        if root.childNode(withName: "htHrsShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHrsShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHorseradishShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHorseradishMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
