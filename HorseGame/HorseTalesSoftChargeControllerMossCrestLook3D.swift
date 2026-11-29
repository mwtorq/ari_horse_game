import SceneKit
import UIKit

/// Soft HT SoftChargeControllerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChargeControllerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEBWBlooms(on: root)
        addEBWStems(on: root)
        addEBWLeaves(on: root)
        addEBWBees(on: root)
        addEBWDew(on: root)
        addEBWGrass(on: root)
        addEBWButterfly(on: root)
        addEBWStone(on: root)
        addEBWSoil(on: root)
        addEBWCloth(on: root)
        addEBWBase(on: root)
        addEBWShadow(on: root)
        polishSoftChargeControllerMossCrestMaterials(on: root)
    }

    private static func addEBWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEBWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBWBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softChargeControllerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEBWStems(on root: SCNNode) {
        if root.childNode(withName: "htEBWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBWStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softChargeControllerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEBWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEBWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBWLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softChargeControllerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEBWBees(on root: SCNNode) {
        if root.childNode(withName: "htEBWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBWBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softChargeControllerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEBWDew(on root: SCNNode) {
        if root.childNode(withName: "htEBWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBWDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softChargeControllerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEBWGrass(on root: SCNNode) {
        if root.childNode(withName: "htEBWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBWGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softChargeControllerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEBWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEBWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBWButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softChargeControllerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEBWStone(on root: SCNNode) {
        if root.childNode(withName: "htEBWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBWStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softChargeControllerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEBWSoil(on root: SCNNode) {
        if root.childNode(withName: "htEBWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBWSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChargeControllerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEBWCloth(on root: SCNNode) {
        if root.childNode(withName: "htEBWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBWCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChargeControllerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEBWBase(on root: SCNNode) {
        if root.childNode(withName: "htEBWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBWBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChargeControllerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEBWShadow(on root: SCNNode) {
        if root.childNode(withName: "htEBWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBWShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChargeControllerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChargeControllerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
