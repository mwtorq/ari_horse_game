import SceneKit
import UIKit

/// Soft HT SoftThermometerShowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftThermometerShowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGBBBlooms(on: root)
        addGBBStems(on: root)
        addGBBLeaves(on: root)
        addGBBBees(on: root)
        addGBBDew(on: root)
        addGBBGrass(on: root)
        addGBBButterfly(on: root)
        addGBBStone(on: root)
        addGBBSoil(on: root)
        addGBBCloth(on: root)
        addGBBBase(on: root)
        addGBBShadow(on: root)
        polishSoftThermometerShowMossCrestMaterials(on: root)
    }

    private static func addGBBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGBBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBBBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softThermometerShowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGBBStems(on root: SCNNode) {
        if root.childNode(withName: "htGBBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBBStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softThermometerShowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGBBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGBBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBBLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softThermometerShowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGBBBees(on root: SCNNode) {
        if root.childNode(withName: "htGBBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBBBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softThermometerShowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGBBDew(on root: SCNNode) {
        if root.childNode(withName: "htGBBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBBDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softThermometerShowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGBBGrass(on root: SCNNode) {
        if root.childNode(withName: "htGBBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBBGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softThermometerShowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGBBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGBBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBBButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softThermometerShowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGBBStone(on root: SCNNode) {
        if root.childNode(withName: "htGBBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBBStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softThermometerShowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGBBSoil(on root: SCNNode) {
        if root.childNode(withName: "htGBBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBBSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softThermometerShowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGBBCloth(on root: SCNNode) {
        if root.childNode(withName: "htGBBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBBCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softThermometerShowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGBBBase(on root: SCNNode) {
        if root.childNode(withName: "htGBBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBBBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softThermometerShowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGBBShadow(on root: SCNNode) {
        if root.childNode(withName: "htGBBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGBBShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softThermometerShowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftThermometerShowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
