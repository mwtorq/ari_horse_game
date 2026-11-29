import SceneKit
import UIKit

/// Soft HT SoftQuinoa accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftQuinoaLook3D {

    static func applyAll(on root: SCNNode) {
        addSqnBlooms(on: root)
        addSqnStems(on: root)
        addSqnLeaves(on: root)
        addSqnBees(on: root)
        addSqnDew(on: root)
        addSqnGrass(on: root)
        addSqnButterfly(on: root)
        addSqnStone(on: root)
        addSqnSoil(on: root)
        addSqnCloth(on: root)
        addSqnBase(on: root)
        addSqnShadow(on: root)
        polishSoftQuinoaMaterials(on: root)
    }

    private static func addSqnBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSqnBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqnBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softQuinoaBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSqnStems(on root: SCNNode) {
        if root.childNode(withName: "htSqnStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqnStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softQuinoaStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSqnLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSqnLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqnLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softQuinoaLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSqnBees(on root: SCNNode) {
        if root.childNode(withName: "htSqnBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqnBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softQuinoaBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSqnDew(on root: SCNNode) {
        if root.childNode(withName: "htSqnDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqnDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softQuinoaDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSqnGrass(on root: SCNNode) {
        if root.childNode(withName: "htSqnGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqnGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softQuinoaGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSqnButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSqnButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqnButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softQuinoaButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSqnStone(on root: SCNNode) {
        if root.childNode(withName: "htSqnStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqnStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softQuinoaStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSqnSoil(on root: SCNNode) {
        if root.childNode(withName: "htSqnSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqnSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softQuinoaSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSqnCloth(on root: SCNNode) {
        if root.childNode(withName: "htSqnCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqnCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softQuinoaCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSqnBase(on root: SCNNode) {
        if root.childNode(withName: "htSqnBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqnBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softQuinoaBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSqnShadow(on root: SCNNode) {
        if root.childNode(withName: "htSqnShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqnShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softQuinoaShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftQuinoaMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
