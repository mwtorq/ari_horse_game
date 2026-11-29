import SceneKit
import UIKit

/// Soft HT SoftLemonVerbenaBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLemonVerbenaBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addLvxBlooms(on: root)
        addLvxStems(on: root)
        addLvxLeaves(on: root)
        addLvxBees(on: root)
        addLvxDew(on: root)
        addLvxGrass(on: root)
        addLvxButterfly(on: root)
        addLvxStone(on: root)
        addLvxSoil(on: root)
        addLvxCloth(on: root)
        addLvxBase(on: root)
        addLvxShadow(on: root)
        polishSoftLemonVerbenaBloomMaterials(on: root)
    }

    private static func addLvxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLvxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLvxBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softLemonVerbenaBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.58 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLvxStems(on root: SCNNode) {
        if root.childNode(withName: "htLvxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLvxStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softLemonVerbenaBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.58 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLvxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLvxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLvxLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softLemonVerbenaBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.53)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLvxBees(on root: SCNNode) {
        if root.childNode(withName: "htLvxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLvxBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softLemonVerbenaBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.68)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLvxDew(on root: SCNNode) {
        if root.childNode(withName: "htLvxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLvxDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softLemonVerbenaBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.63)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLvxGrass(on root: SCNNode) {
        if root.childNode(withName: "htLvxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLvxGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softLemonVerbenaBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.48)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLvxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLvxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLvxButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softLemonVerbenaBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.73)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLvxStone(on root: SCNNode) {
        if root.childNode(withName: "htLvxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLvxStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softLemonVerbenaBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.73)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLvxSoil(on root: SCNNode) {
        if root.childNode(withName: "htLvxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLvxSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLemonVerbenaBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.63)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLvxCloth(on root: SCNNode) {
        if root.childNode(withName: "htLvxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLvxCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLemonVerbenaBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.63)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLvxBase(on root: SCNNode) {
        if root.childNode(withName: "htLvxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLvxBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLemonVerbenaBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.63)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLvxShadow(on root: SCNNode) {
        if root.childNode(withName: "htLvxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLvxShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLemonVerbenaBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.63)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLemonVerbenaBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
