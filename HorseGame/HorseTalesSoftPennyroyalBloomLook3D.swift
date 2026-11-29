import SceneKit
import UIKit

/// Soft HT SoftPennyroyalBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPennyroyalBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addPybBlooms(on: root)
        addPybStems(on: root)
        addPybLeaves(on: root)
        addPybBees(on: root)
        addPybDew(on: root)
        addPybGrass(on: root)
        addPybButterfly(on: root)
        addPybStone(on: root)
        addPybSoil(on: root)
        addPybCloth(on: root)
        addPybBase(on: root)
        addPybShadow(on: root)
        polishSoftPennyroyalBloomMaterials(on: root)
    }

    private static func addPybBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPybBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPybBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPennyroyalBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.57 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPybStems(on root: SCNNode) {
        if root.childNode(withName: "htPybStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPybStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPennyroyalBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.57 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPybLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPybLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPybLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPennyroyalBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.52)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPybBees(on root: SCNNode) {
        if root.childNode(withName: "htPybBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPybBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPennyroyalBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.67)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPybDew(on root: SCNNode) {
        if root.childNode(withName: "htPybDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPybDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPennyroyalBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.62)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPybGrass(on root: SCNNode) {
        if root.childNode(withName: "htPybGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPybGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPennyroyalBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.47)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPybButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPybButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPybButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPennyroyalBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPybStone(on root: SCNNode) {
        if root.childNode(withName: "htPybStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPybStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPennyroyalBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.72)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPybSoil(on root: SCNNode) {
        if root.childNode(withName: "htPybSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPybSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPennyroyalBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.62)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPybCloth(on root: SCNNode) {
        if root.childNode(withName: "htPybCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPybCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPennyroyalBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.62)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPybBase(on root: SCNNode) {
        if root.childNode(withName: "htPybBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPybBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPennyroyalBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.62)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPybShadow(on root: SCNNode) {
        if root.childNode(withName: "htPybShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPybShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPennyroyalBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.62)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPennyroyalBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
