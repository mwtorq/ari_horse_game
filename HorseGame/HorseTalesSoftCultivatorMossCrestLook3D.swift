import SceneKit
import UIKit

/// Soft HT SoftCultivatorMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCultivatorMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCADBlooms(on: root)
        addCADStems(on: root)
        addCADLeaves(on: root)
        addCADBees(on: root)
        addCADDew(on: root)
        addCADGrass(on: root)
        addCADButterfly(on: root)
        addCADStone(on: root)
        addCADSoil(on: root)
        addCADCloth(on: root)
        addCADBase(on: root)
        addCADShadow(on: root)
        polishSoftCultivatorMossCrestMaterials(on: root)
    }

    private static func addCADBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCADBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCADBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCultivatorMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCADStems(on root: SCNNode) {
        if root.childNode(withName: "htCADStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCADStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCultivatorMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCADLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCADLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCADLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCultivatorMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCADBees(on root: SCNNode) {
        if root.childNode(withName: "htCADBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCADBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCultivatorMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCADDew(on root: SCNNode) {
        if root.childNode(withName: "htCADDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCADDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCultivatorMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCADGrass(on root: SCNNode) {
        if root.childNode(withName: "htCADGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCADGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCultivatorMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCADButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCADButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCADButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCultivatorMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCADStone(on root: SCNNode) {
        if root.childNode(withName: "htCADStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCADStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCultivatorMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCADSoil(on root: SCNNode) {
        if root.childNode(withName: "htCADSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCADSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCultivatorMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCADCloth(on root: SCNNode) {
        if root.childNode(withName: "htCADCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCADCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCultivatorMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCADBase(on root: SCNNode) {
        if root.childNode(withName: "htCADBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCADBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCultivatorMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCADShadow(on root: SCNNode) {
        if root.childNode(withName: "htCADShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCADShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCultivatorMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCultivatorMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
