import SceneKit
import UIKit

/// Soft HT SoftRecipSawMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRecipSawMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDDDBlooms(on: root)
        addDDDStems(on: root)
        addDDDLeaves(on: root)
        addDDDBees(on: root)
        addDDDDew(on: root)
        addDDDGrass(on: root)
        addDDDButterfly(on: root)
        addDDDStone(on: root)
        addDDDSoil(on: root)
        addDDDCloth(on: root)
        addDDDBase(on: root)
        addDDDShadow(on: root)
        polishSoftRecipSawMossCrestMaterials(on: root)
    }

    private static func addDDDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDDDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDDBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softRecipSawMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDDDStems(on root: SCNNode) {
        if root.childNode(withName: "htDDDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDDStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softRecipSawMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDDDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDDDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDDLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softRecipSawMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDDDBees(on root: SCNNode) {
        if root.childNode(withName: "htDDDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDDBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softRecipSawMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDDDDew(on root: SCNNode) {
        if root.childNode(withName: "htDDDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDDDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softRecipSawMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDDDGrass(on root: SCNNode) {
        if root.childNode(withName: "htDDDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDDGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softRecipSawMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDDDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDDDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDDButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softRecipSawMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDDDStone(on root: SCNNode) {
        if root.childNode(withName: "htDDDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDDStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softRecipSawMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDDDSoil(on root: SCNNode) {
        if root.childNode(withName: "htDDDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDDSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRecipSawMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDDDCloth(on root: SCNNode) {
        if root.childNode(withName: "htDDDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDDCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRecipSawMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDDDBase(on root: SCNNode) {
        if root.childNode(withName: "htDDDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDDBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRecipSawMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDDDShadow(on root: SCNNode) {
        if root.childNode(withName: "htDDDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDDShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRecipSawMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRecipSawMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
