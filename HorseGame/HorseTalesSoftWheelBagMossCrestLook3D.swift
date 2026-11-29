import SceneKit
import UIKit

/// Soft HT SoftWheelBagMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWheelBagMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addERWBlooms(on: root)
        addERWStems(on: root)
        addERWLeaves(on: root)
        addERWBees(on: root)
        addERWDew(on: root)
        addERWGrass(on: root)
        addERWButterfly(on: root)
        addERWStone(on: root)
        addERWSoil(on: root)
        addERWCloth(on: root)
        addERWBase(on: root)
        addERWShadow(on: root)
        polishSoftWheelBagMossCrestMaterials(on: root)
    }

    private static func addERWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htERWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERWBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softWheelBagMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addERWStems(on root: SCNNode) {
        if root.childNode(withName: "htERWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERWStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softWheelBagMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addERWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htERWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERWLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softWheelBagMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addERWBees(on root: SCNNode) {
        if root.childNode(withName: "htERWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERWBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softWheelBagMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addERWDew(on root: SCNNode) {
        if root.childNode(withName: "htERWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERWDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softWheelBagMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addERWGrass(on root: SCNNode) {
        if root.childNode(withName: "htERWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERWGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softWheelBagMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addERWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htERWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERWButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softWheelBagMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addERWStone(on root: SCNNode) {
        if root.childNode(withName: "htERWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERWStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softWheelBagMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addERWSoil(on root: SCNNode) {
        if root.childNode(withName: "htERWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERWSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWheelBagMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addERWCloth(on root: SCNNode) {
        if root.childNode(withName: "htERWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERWCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWheelBagMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addERWBase(on root: SCNNode) {
        if root.childNode(withName: "htERWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERWBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWheelBagMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addERWShadow(on root: SCNNode) {
        if root.childNode(withName: "htERWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERWShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWheelBagMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWheelBagMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
