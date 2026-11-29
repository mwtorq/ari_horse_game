import SceneKit
import UIKit

/// Soft HT SoftComboElementMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftComboElementMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAZDBlooms(on: root)
        addAZDStems(on: root)
        addAZDLeaves(on: root)
        addAZDBees(on: root)
        addAZDDew(on: root)
        addAZDGrass(on: root)
        addAZDButterfly(on: root)
        addAZDStone(on: root)
        addAZDSoil(on: root)
        addAZDCloth(on: root)
        addAZDBase(on: root)
        addAZDShadow(on: root)
        polishSoftComboElementMossCrestMaterials(on: root)
    }

    private static func addAZDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAZDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZDBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softComboElementMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAZDStems(on root: SCNNode) {
        if root.childNode(withName: "htAZDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZDStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softComboElementMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAZDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAZDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZDLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softComboElementMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAZDBees(on root: SCNNode) {
        if root.childNode(withName: "htAZDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZDBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softComboElementMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAZDDew(on root: SCNNode) {
        if root.childNode(withName: "htAZDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZDDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softComboElementMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAZDGrass(on root: SCNNode) {
        if root.childNode(withName: "htAZDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZDGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softComboElementMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAZDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAZDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZDButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softComboElementMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAZDStone(on root: SCNNode) {
        if root.childNode(withName: "htAZDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZDStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softComboElementMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAZDSoil(on root: SCNNode) {
        if root.childNode(withName: "htAZDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZDSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softComboElementMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAZDCloth(on root: SCNNode) {
        if root.childNode(withName: "htAZDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZDCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softComboElementMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAZDBase(on root: SCNNode) {
        if root.childNode(withName: "htAZDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZDBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softComboElementMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAZDShadow(on root: SCNNode) {
        if root.childNode(withName: "htAZDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZDShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softComboElementMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftComboElementMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
