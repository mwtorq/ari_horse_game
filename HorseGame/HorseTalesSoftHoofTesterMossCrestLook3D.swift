import SceneKit
import UIKit

/// Soft HT SoftHoofTesterMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHoofTesterMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBAZBlooms(on: root)
        addBAZStems(on: root)
        addBAZLeaves(on: root)
        addBAZBees(on: root)
        addBAZDew(on: root)
        addBAZGrass(on: root)
        addBAZButterfly(on: root)
        addBAZStone(on: root)
        addBAZSoil(on: root)
        addBAZCloth(on: root)
        addBAZBase(on: root)
        addBAZShadow(on: root)
        polishSoftHoofTesterMossCrestMaterials(on: root)
    }

    private static func addBAZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBAZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAZBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softHoofTesterMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBAZStems(on root: SCNNode) {
        if root.childNode(withName: "htBAZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAZStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softHoofTesterMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBAZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBAZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAZLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softHoofTesterMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBAZBees(on root: SCNNode) {
        if root.childNode(withName: "htBAZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAZBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softHoofTesterMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBAZDew(on root: SCNNode) {
        if root.childNode(withName: "htBAZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAZDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softHoofTesterMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBAZGrass(on root: SCNNode) {
        if root.childNode(withName: "htBAZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAZGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softHoofTesterMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBAZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBAZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAZButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softHoofTesterMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBAZStone(on root: SCNNode) {
        if root.childNode(withName: "htBAZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAZStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softHoofTesterMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBAZSoil(on root: SCNNode) {
        if root.childNode(withName: "htBAZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAZSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHoofTesterMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBAZCloth(on root: SCNNode) {
        if root.childNode(withName: "htBAZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAZCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHoofTesterMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBAZBase(on root: SCNNode) {
        if root.childNode(withName: "htBAZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAZBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHoofTesterMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBAZShadow(on root: SCNNode) {
        if root.childNode(withName: "htBAZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAZShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHoofTesterMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHoofTesterMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
