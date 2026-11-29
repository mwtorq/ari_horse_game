import SceneKit
import UIKit

/// Soft HT SoftBeeBalmBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBeeBalmBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addBbbBlooms(on: root)
        addBbbStems(on: root)
        addBbbLeaves(on: root)
        addBbbBees(on: root)
        addBbbDew(on: root)
        addBbbGrass(on: root)
        addBbbButterfly(on: root)
        addBbbStone(on: root)
        addBbbSoil(on: root)
        addBbbCloth(on: root)
        addBbbBase(on: root)
        addBbbShadow(on: root)
        polishSoftBeeBalmBloomMaterials(on: root)
    }

    private static func addBbbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBbbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbbBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBeeBalmBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.46 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBbbStems(on root: SCNNode) {
        if root.childNode(withName: "htBbbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbbStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBeeBalmBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.46 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBbbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBbbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbbLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBeeBalmBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.41)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBbbBees(on root: SCNNode) {
        if root.childNode(withName: "htBbbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbbBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBeeBalmBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.56)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBbbDew(on root: SCNNode) {
        if root.childNode(withName: "htBbbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbbDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBeeBalmBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.51)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBbbGrass(on root: SCNNode) {
        if root.childNode(withName: "htBbbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbbGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBeeBalmBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.36)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBbbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBbbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbbButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBeeBalmBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.61)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBbbStone(on root: SCNNode) {
        if root.childNode(withName: "htBbbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbbStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBeeBalmBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.61)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBbbSoil(on root: SCNNode) {
        if root.childNode(withName: "htBbbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbbSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBeeBalmBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.51)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBbbCloth(on root: SCNNode) {
        if root.childNode(withName: "htBbbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbbCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBeeBalmBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.51)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBbbBase(on root: SCNNode) {
        if root.childNode(withName: "htBbbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbbBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBeeBalmBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.51)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBbbShadow(on root: SCNNode) {
        if root.childNode(withName: "htBbbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBbbShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBeeBalmBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.51)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBeeBalmBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
