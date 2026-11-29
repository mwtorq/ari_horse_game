import SceneKit
import UIKit

/// Soft HT SoftChickling accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChicklingLook3D {

    static func applyAll(on root: SCNNode) {
        addClkBlooms(on: root)
        addClkStems(on: root)
        addClkLeaves(on: root)
        addClkBees(on: root)
        addClkDew(on: root)
        addClkGrass(on: root)
        addClkButterfly(on: root)
        addClkStone(on: root)
        addClkSoil(on: root)
        addClkCloth(on: root)
        addClkBase(on: root)
        addClkShadow(on: root)
        polishSoftChicklingMaterials(on: root)
    }

    private static func addClkBlooms(on root: SCNNode) {
        if root.childNode(withName: "htClkBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClkBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softChicklingBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addClkStems(on root: SCNNode) {
        if root.childNode(withName: "htClkStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClkStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softChicklingStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addClkLeaves(on root: SCNNode) {
        if root.childNode(withName: "htClkLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClkLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softChicklingLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addClkBees(on root: SCNNode) {
        if root.childNode(withName: "htClkBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClkBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softChicklingBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addClkDew(on root: SCNNode) {
        if root.childNode(withName: "htClkDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClkDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softChicklingDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addClkGrass(on root: SCNNode) {
        if root.childNode(withName: "htClkGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClkGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softChicklingGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addClkButterfly(on root: SCNNode) {
        if root.childNode(withName: "htClkButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClkButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softChicklingButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addClkStone(on root: SCNNode) {
        if root.childNode(withName: "htClkStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClkStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softChicklingStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addClkSoil(on root: SCNNode) {
        if root.childNode(withName: "htClkSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClkSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChicklingSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addClkCloth(on root: SCNNode) {
        if root.childNode(withName: "htClkCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClkCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChicklingCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addClkBase(on root: SCNNode) {
        if root.childNode(withName: "htClkBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClkBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChicklingBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addClkShadow(on root: SCNNode) {
        if root.childNode(withName: "htClkShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClkShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChicklingShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChicklingMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
