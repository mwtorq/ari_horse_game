import SceneKit
import UIKit

/// Soft HT SoftServiceberry accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftServiceberryLook3D {

    static func applyAll(on root: SCNNode) {
        addSsbBlooms(on: root)
        addSsbStems(on: root)
        addSsbLeaves(on: root)
        addSsbBees(on: root)
        addSsbDew(on: root)
        addSsbGrass(on: root)
        addSsbButterfly(on: root)
        addSsbStone(on: root)
        addSsbSoil(on: root)
        addSsbCloth(on: root)
        addSsbBase(on: root)
        addSsbShadow(on: root)
        polishSoftServiceberryMaterials(on: root)
    }

    private static func addSsbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSsbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsbBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softServiceberryBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSsbStems(on root: SCNNode) {
        if root.childNode(withName: "htSsbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsbStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softServiceberryStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSsbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSsbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsbLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softServiceberryLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSsbBees(on root: SCNNode) {
        if root.childNode(withName: "htSsbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsbBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softServiceberryBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSsbDew(on root: SCNNode) {
        if root.childNode(withName: "htSsbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsbDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softServiceberryDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSsbGrass(on root: SCNNode) {
        if root.childNode(withName: "htSsbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsbGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softServiceberryGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSsbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSsbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsbButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softServiceberryButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSsbStone(on root: SCNNode) {
        if root.childNode(withName: "htSsbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsbStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softServiceberryStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSsbSoil(on root: SCNNode) {
        if root.childNode(withName: "htSsbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsbSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softServiceberrySoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSsbCloth(on root: SCNNode) {
        if root.childNode(withName: "htSsbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsbCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softServiceberryCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSsbBase(on root: SCNNode) {
        if root.childNode(withName: "htSsbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsbBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softServiceberryBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSsbShadow(on root: SCNNode) {
        if root.childNode(withName: "htSsbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsbShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softServiceberryShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftServiceberryMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
