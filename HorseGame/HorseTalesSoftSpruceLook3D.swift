import SceneKit
import UIKit

/// Soft HT SoftSpruce accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpruceLook3D {

    static func applyAll(on root: SCNNode) {
        addSsuBlooms(on: root)
        addSsuStems(on: root)
        addSsuLeaves(on: root)
        addSsuBees(on: root)
        addSsuDew(on: root)
        addSsuGrass(on: root)
        addSsuButterfly(on: root)
        addSsuStone(on: root)
        addSsuSoil(on: root)
        addSsuCloth(on: root)
        addSsuBase(on: root)
        addSsuShadow(on: root)
        polishSoftSpruceMaterials(on: root)
    }

    private static func addSsuBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSsuBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsuBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpruceBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSsuStems(on root: SCNNode) {
        if root.childNode(withName: "htSsuStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsuStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpruceStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSsuLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSsuLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsuLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpruceLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSsuBees(on root: SCNNode) {
        if root.childNode(withName: "htSsuBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsuBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpruceBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSsuDew(on root: SCNNode) {
        if root.childNode(withName: "htSsuDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsuDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpruceDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSsuGrass(on root: SCNNode) {
        if root.childNode(withName: "htSsuGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsuGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpruceGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSsuButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSsuButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsuButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpruceButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSsuStone(on root: SCNNode) {
        if root.childNode(withName: "htSsuStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsuStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpruceStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSsuSoil(on root: SCNNode) {
        if root.childNode(withName: "htSsuSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsuSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSpruceSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSsuCloth(on root: SCNNode) {
        if root.childNode(withName: "htSsuCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsuCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSpruceCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSsuBase(on root: SCNNode) {
        if root.childNode(withName: "htSsuBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsuBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSpruceBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSsuShadow(on root: SCNNode) {
        if root.childNode(withName: "htSsuShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsuShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSpruceShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpruceMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
