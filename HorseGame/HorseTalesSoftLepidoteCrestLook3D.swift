import SceneKit
import UIKit

/// Soft HT SoftLepidoteCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLepidoteCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEewBlooms(on: root)
        addEewStems(on: root)
        addEewLeaves(on: root)
        addEewBees(on: root)
        addEewDew(on: root)
        addEewGrass(on: root)
        addEewButterfly(on: root)
        addEewStone(on: root)
        addEewSoil(on: root)
        addEewCloth(on: root)
        addEewBase(on: root)
        addEewShadow(on: root)
        polishSoftLepidoteCrestMaterials(on: root)
    }

    private static func addEewBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEewBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEewBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softLepidoteCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEewStems(on root: SCNNode) {
        if root.childNode(withName: "htEewStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEewStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softLepidoteCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEewLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEewLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEewLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softLepidoteCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEewBees(on root: SCNNode) {
        if root.childNode(withName: "htEewBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEewBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softLepidoteCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEewDew(on root: SCNNode) {
        if root.childNode(withName: "htEewDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEewDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softLepidoteCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEewGrass(on root: SCNNode) {
        if root.childNode(withName: "htEewGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEewGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softLepidoteCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEewButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEewButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEewButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softLepidoteCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEewStone(on root: SCNNode) {
        if root.childNode(withName: "htEewStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEewStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softLepidoteCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEewSoil(on root: SCNNode) {
        if root.childNode(withName: "htEewSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEewSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLepidoteCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEewCloth(on root: SCNNode) {
        if root.childNode(withName: "htEewCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEewCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLepidoteCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEewBase(on root: SCNNode) {
        if root.childNode(withName: "htEewBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEewBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLepidoteCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEewShadow(on root: SCNNode) {
        if root.childNode(withName: "htEewShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEewShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLepidoteCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLepidoteCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
