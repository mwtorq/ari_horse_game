import SceneKit
import UIKit

/// Soft HT SoftCatsear accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCatsearLook3D {

    static func applyAll(on root: SCNNode) {
        addCtsBlooms(on: root)
        addCtsStems(on: root)
        addCtsLeaves(on: root)
        addCtsBees(on: root)
        addCtsDew(on: root)
        addCtsGrass(on: root)
        addCtsButterfly(on: root)
        addCtsStone(on: root)
        addCtsSoil(on: root)
        addCtsCloth(on: root)
        addCtsBase(on: root)
        addCtsShadow(on: root)
        polishSoftCatsearMaterials(on: root)
    }

    private static func addCtsBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCtsBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtsBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCatsearBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCtsStems(on root: SCNNode) {
        if root.childNode(withName: "htCtsStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtsStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCatsearStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCtsLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCtsLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtsLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCatsearLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCtsBees(on root: SCNNode) {
        if root.childNode(withName: "htCtsBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtsBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCatsearBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCtsDew(on root: SCNNode) {
        if root.childNode(withName: "htCtsDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtsDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCatsearDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCtsGrass(on root: SCNNode) {
        if root.childNode(withName: "htCtsGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtsGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCatsearGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCtsButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCtsButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtsButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCatsearButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCtsStone(on root: SCNNode) {
        if root.childNode(withName: "htCtsStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtsStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCatsearStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCtsSoil(on root: SCNNode) {
        if root.childNode(withName: "htCtsSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtsSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCatsearSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCtsCloth(on root: SCNNode) {
        if root.childNode(withName: "htCtsCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtsCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCatsearCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCtsBase(on root: SCNNode) {
        if root.childNode(withName: "htCtsBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtsBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCatsearBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCtsShadow(on root: SCNNode) {
        if root.childNode(withName: "htCtsShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtsShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCatsearShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCatsearMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
