import SceneKit
import UIKit

/// Soft HT SoftRainGardenMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRainGardenMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAQHBlooms(on: root)
        addAQHStems(on: root)
        addAQHLeaves(on: root)
        addAQHBees(on: root)
        addAQHDew(on: root)
        addAQHGrass(on: root)
        addAQHButterfly(on: root)
        addAQHStone(on: root)
        addAQHSoil(on: root)
        addAQHCloth(on: root)
        addAQHBase(on: root)
        addAQHShadow(on: root)
        polishSoftRainGardenMossCrestMaterials(on: root)
    }

    private static func addAQHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAQHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQHBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softRainGardenMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAQHStems(on root: SCNNode) {
        if root.childNode(withName: "htAQHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQHStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softRainGardenMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAQHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAQHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQHLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softRainGardenMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAQHBees(on root: SCNNode) {
        if root.childNode(withName: "htAQHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQHBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softRainGardenMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAQHDew(on root: SCNNode) {
        if root.childNode(withName: "htAQHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQHDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softRainGardenMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAQHGrass(on root: SCNNode) {
        if root.childNode(withName: "htAQHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQHGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softRainGardenMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAQHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAQHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQHButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softRainGardenMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAQHStone(on root: SCNNode) {
        if root.childNode(withName: "htAQHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQHStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softRainGardenMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAQHSoil(on root: SCNNode) {
        if root.childNode(withName: "htAQHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQHSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRainGardenMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAQHCloth(on root: SCNNode) {
        if root.childNode(withName: "htAQHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQHCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRainGardenMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAQHBase(on root: SCNNode) {
        if root.childNode(withName: "htAQHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQHBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRainGardenMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAQHShadow(on root: SCNNode) {
        if root.childNode(withName: "htAQHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQHShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRainGardenMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRainGardenMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
