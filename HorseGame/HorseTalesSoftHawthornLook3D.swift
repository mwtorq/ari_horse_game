import SceneKit
import UIKit

/// Soft HT SoftHawthorn accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHawthornLook3D {

    static func applyAll(on root: SCNNode) {
        addShtBlooms(on: root)
        addShtStems(on: root)
        addShtLeaves(on: root)
        addShtBees(on: root)
        addShtDew(on: root)
        addShtGrass(on: root)
        addShtButterfly(on: root)
        addShtStone(on: root)
        addShtSoil(on: root)
        addShtCloth(on: root)
        addShtBase(on: root)
        addShtShadow(on: root)
        polishSoftHawthornMaterials(on: root)
    }

    private static func addShtBlooms(on root: SCNNode) {
        if root.childNode(withName: "htShtBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShtBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softHawthornBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addShtStems(on root: SCNNode) {
        if root.childNode(withName: "htShtStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShtStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softHawthornStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addShtLeaves(on root: SCNNode) {
        if root.childNode(withName: "htShtLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShtLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softHawthornLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addShtBees(on root: SCNNode) {
        if root.childNode(withName: "htShtBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShtBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softHawthornBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addShtDew(on root: SCNNode) {
        if root.childNode(withName: "htShtDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShtDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softHawthornDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addShtGrass(on root: SCNNode) {
        if root.childNode(withName: "htShtGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShtGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softHawthornGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addShtButterfly(on root: SCNNode) {
        if root.childNode(withName: "htShtButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShtButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softHawthornButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addShtStone(on root: SCNNode) {
        if root.childNode(withName: "htShtStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShtStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softHawthornStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addShtSoil(on root: SCNNode) {
        if root.childNode(withName: "htShtSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShtSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHawthornSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addShtCloth(on root: SCNNode) {
        if root.childNode(withName: "htShtCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShtCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHawthornCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addShtBase(on root: SCNNode) {
        if root.childNode(withName: "htShtBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShtBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHawthornBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addShtShadow(on root: SCNNode) {
        if root.childNode(withName: "htShtShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShtShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHawthornShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHawthornMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
