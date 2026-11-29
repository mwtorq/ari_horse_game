import SceneKit
import UIKit

/// Soft HT SoftHolly accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHollyLook3D {

    static func applyAll(on root: SCNNode) {
        addSlyBlooms(on: root)
        addSlyStems(on: root)
        addSlyLeaves(on: root)
        addSlyBees(on: root)
        addSlyDew(on: root)
        addSlyGrass(on: root)
        addSlyButterfly(on: root)
        addSlyStone(on: root)
        addSlySoil(on: root)
        addSlyCloth(on: root)
        addSlyBase(on: root)
        addSlyShadow(on: root)
        polishSoftHollyMaterials(on: root)
    }

    private static func addSlyBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSlyBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlyBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHollyBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSlyStems(on root: SCNNode) {
        if root.childNode(withName: "htSlyStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlyStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHollyStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSlyLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSlyLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlyLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHollyLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSlyBees(on root: SCNNode) {
        if root.childNode(withName: "htSlyBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlyBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHollyBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSlyDew(on root: SCNNode) {
        if root.childNode(withName: "htSlyDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlyDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHollyDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSlyGrass(on root: SCNNode) {
        if root.childNode(withName: "htSlyGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlyGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHollyGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSlyButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSlyButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlyButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHollyButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSlyStone(on root: SCNNode) {
        if root.childNode(withName: "htSlyStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlyStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHollyStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSlySoil(on root: SCNNode) {
        if root.childNode(withName: "htSlySoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlySoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHollySoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSlyCloth(on root: SCNNode) {
        if root.childNode(withName: "htSlyCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlyCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHollyCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSlyBase(on root: SCNNode) {
        if root.childNode(withName: "htSlyBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlyBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHollyBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSlyShadow(on root: SCNNode) {
        if root.childNode(withName: "htSlyShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSlyShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHollyShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHollyMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
