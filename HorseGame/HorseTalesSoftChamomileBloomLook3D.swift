import SceneKit
import UIKit

/// Soft HT SoftChamomileBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChamomileBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addChbBlooms(on: root)
        addChbStems(on: root)
        addChbLeaves(on: root)
        addChbBees(on: root)
        addChbDew(on: root)
        addChbGrass(on: root)
        addChbButterfly(on: root)
        addChbStone(on: root)
        addChbSoil(on: root)
        addChbCloth(on: root)
        addChbBase(on: root)
        addChbShadow(on: root)
        polishSoftChamomileBloomMaterials(on: root)
    }

    private static func addChbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htChbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChbBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softChamomileBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.57 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addChbStems(on root: SCNNode) {
        if root.childNode(withName: "htChbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChbStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softChamomileBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.57 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addChbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htChbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChbLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softChamomileBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.52)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addChbBees(on root: SCNNode) {
        if root.childNode(withName: "htChbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChbBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softChamomileBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.67)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addChbDew(on root: SCNNode) {
        if root.childNode(withName: "htChbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChbDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softChamomileBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.62)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addChbGrass(on root: SCNNode) {
        if root.childNode(withName: "htChbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChbGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softChamomileBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.47)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addChbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htChbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChbButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softChamomileBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addChbStone(on root: SCNNode) {
        if root.childNode(withName: "htChbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChbStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softChamomileBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.72)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addChbSoil(on root: SCNNode) {
        if root.childNode(withName: "htChbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChbSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChamomileBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.62)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addChbCloth(on root: SCNNode) {
        if root.childNode(withName: "htChbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChbCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChamomileBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.62)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addChbBase(on root: SCNNode) {
        if root.childNode(withName: "htChbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChbBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChamomileBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.62)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addChbShadow(on root: SCNNode) {
        if root.childNode(withName: "htChbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChbShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChamomileBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.62)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChamomileBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
