import SceneKit
import UIKit

/// Soft HT SoftChippingGogglesMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChippingGogglesMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEJEBlooms(on: root)
        addEJEStems(on: root)
        addEJELeaves(on: root)
        addEJEBees(on: root)
        addEJEDew(on: root)
        addEJEGrass(on: root)
        addEJEButterfly(on: root)
        addEJEStone(on: root)
        addEJESoil(on: root)
        addEJECloth(on: root)
        addEJEBase(on: root)
        addEJEShadow(on: root)
        polishSoftChippingGogglesMossCrestMaterials(on: root)
    }

    private static func addEJEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEJEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJEBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softChippingGogglesMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEJEStems(on root: SCNNode) {
        if root.childNode(withName: "htEJEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJEStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softChippingGogglesMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEJELeaves(on root: SCNNode) {
        if root.childNode(withName: "htEJELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJELeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softChippingGogglesMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEJEBees(on root: SCNNode) {
        if root.childNode(withName: "htEJEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJEBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softChippingGogglesMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEJEDew(on root: SCNNode) {
        if root.childNode(withName: "htEJEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJEDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softChippingGogglesMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEJEGrass(on root: SCNNode) {
        if root.childNode(withName: "htEJEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJEGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softChippingGogglesMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEJEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEJEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJEButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softChippingGogglesMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEJEStone(on root: SCNNode) {
        if root.childNode(withName: "htEJEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJEStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softChippingGogglesMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEJESoil(on root: SCNNode) {
        if root.childNode(withName: "htEJESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJESoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChippingGogglesMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEJECloth(on root: SCNNode) {
        if root.childNode(withName: "htEJECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJECloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChippingGogglesMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEJEBase(on root: SCNNode) {
        if root.childNode(withName: "htEJEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJEBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChippingGogglesMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEJEShadow(on root: SCNNode) {
        if root.childNode(withName: "htEJEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJEShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChippingGogglesMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChippingGogglesMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
