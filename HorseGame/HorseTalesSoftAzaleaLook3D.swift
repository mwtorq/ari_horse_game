import SceneKit
import UIKit

/// Soft HT SoftAzalea accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAzaleaLook3D {

    static func applyAll(on root: SCNNode) {
        addSazBlooms(on: root)
        addSazStems(on: root)
        addSazLeaves(on: root)
        addSazBees(on: root)
        addSazDew(on: root)
        addSazGrass(on: root)
        addSazButterfly(on: root)
        addSazStone(on: root)
        addSazSoil(on: root)
        addSazCloth(on: root)
        addSazBase(on: root)
        addSazShadow(on: root)
        polishSoftAzaleaMaterials(on: root)
    }

    private static func addSazBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSazBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSazBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softAzaleaBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSazStems(on root: SCNNode) {
        if root.childNode(withName: "htSazStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSazStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softAzaleaStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSazLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSazLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSazLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softAzaleaLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSazBees(on root: SCNNode) {
        if root.childNode(withName: "htSazBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSazBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softAzaleaBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSazDew(on root: SCNNode) {
        if root.childNode(withName: "htSazDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSazDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softAzaleaDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSazGrass(on root: SCNNode) {
        if root.childNode(withName: "htSazGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSazGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softAzaleaGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSazButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSazButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSazButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softAzaleaButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSazStone(on root: SCNNode) {
        if root.childNode(withName: "htSazStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSazStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softAzaleaStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSazSoil(on root: SCNNode) {
        if root.childNode(withName: "htSazSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSazSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAzaleaSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSazCloth(on root: SCNNode) {
        if root.childNode(withName: "htSazCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSazCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAzaleaCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSazBase(on root: SCNNode) {
        if root.childNode(withName: "htSazBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSazBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAzaleaBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSazShadow(on root: SCNNode) {
        if root.childNode(withName: "htSazShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSazShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAzaleaShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAzaleaMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
