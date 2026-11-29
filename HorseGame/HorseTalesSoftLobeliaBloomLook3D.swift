import SceneKit
import UIKit

/// Soft HT SoftLobeliaBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLobeliaBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addLbbBlooms(on: root)
        addLbbStems(on: root)
        addLbbLeaves(on: root)
        addLbbBees(on: root)
        addLbbDew(on: root)
        addLbbGrass(on: root)
        addLbbButterfly(on: root)
        addLbbStone(on: root)
        addLbbSoil(on: root)
        addLbbCloth(on: root)
        addLbbBase(on: root)
        addLbbShadow(on: root)
        polishSoftLobeliaBloomMaterials(on: root)
    }

    private static func addLbbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLbbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbbBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softLobeliaBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.59 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLbbStems(on root: SCNNode) {
        if root.childNode(withName: "htLbbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbbStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softLobeliaBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.59 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLbbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLbbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbbLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softLobeliaBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.54)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLbbBees(on root: SCNNode) {
        if root.childNode(withName: "htLbbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbbBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softLobeliaBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.69)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLbbDew(on root: SCNNode) {
        if root.childNode(withName: "htLbbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbbDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softLobeliaBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.64)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLbbGrass(on root: SCNNode) {
        if root.childNode(withName: "htLbbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbbGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softLobeliaBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.49)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLbbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLbbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbbButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softLobeliaBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.74)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLbbStone(on root: SCNNode) {
        if root.childNode(withName: "htLbbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbbStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softLobeliaBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.74)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLbbSoil(on root: SCNNode) {
        if root.childNode(withName: "htLbbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbbSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLobeliaBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.64)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLbbCloth(on root: SCNNode) {
        if root.childNode(withName: "htLbbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbbCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLobeliaBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.64)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLbbBase(on root: SCNNode) {
        if root.childNode(withName: "htLbbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbbBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLobeliaBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.64)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLbbShadow(on root: SCNNode) {
        if root.childNode(withName: "htLbbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbbShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLobeliaBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.64)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLobeliaBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
