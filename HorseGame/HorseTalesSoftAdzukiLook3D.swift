import SceneKit
import UIKit

/// Soft HT SoftAdzuki accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAdzukiLook3D {

    static func applyAll(on root: SCNNode) {
        addAdzBlooms(on: root)
        addAdzStems(on: root)
        addAdzLeaves(on: root)
        addAdzBees(on: root)
        addAdzDew(on: root)
        addAdzGrass(on: root)
        addAdzButterfly(on: root)
        addAdzStone(on: root)
        addAdzSoil(on: root)
        addAdzCloth(on: root)
        addAdzBase(on: root)
        addAdzShadow(on: root)
        polishSoftAdzukiMaterials(on: root)
    }

    private static func addAdzBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAdzBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAdzBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softAdzukiBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAdzStems(on root: SCNNode) {
        if root.childNode(withName: "htAdzStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAdzStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softAdzukiStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAdzLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAdzLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAdzLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softAdzukiLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAdzBees(on root: SCNNode) {
        if root.childNode(withName: "htAdzBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAdzBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softAdzukiBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAdzDew(on root: SCNNode) {
        if root.childNode(withName: "htAdzDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAdzDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softAdzukiDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAdzGrass(on root: SCNNode) {
        if root.childNode(withName: "htAdzGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAdzGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softAdzukiGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAdzButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAdzButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAdzButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softAdzukiButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAdzStone(on root: SCNNode) {
        if root.childNode(withName: "htAdzStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAdzStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softAdzukiStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAdzSoil(on root: SCNNode) {
        if root.childNode(withName: "htAdzSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAdzSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAdzukiSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAdzCloth(on root: SCNNode) {
        if root.childNode(withName: "htAdzCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAdzCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAdzukiCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAdzBase(on root: SCNNode) {
        if root.childNode(withName: "htAdzBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAdzBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAdzukiBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAdzShadow(on root: SCNNode) {
        if root.childNode(withName: "htAdzShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAdzShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAdzukiShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAdzukiMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
