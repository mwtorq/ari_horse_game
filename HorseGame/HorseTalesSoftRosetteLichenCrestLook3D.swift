import SceneKit
import UIKit

/// Soft HT SoftRosetteLichenCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRosetteLichenCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addRovBlooms(on: root)
        addRovStems(on: root)
        addRovLeaves(on: root)
        addRovBees(on: root)
        addRovDew(on: root)
        addRovGrass(on: root)
        addRovButterfly(on: root)
        addRovStone(on: root)
        addRovSoil(on: root)
        addRovCloth(on: root)
        addRovBase(on: root)
        addRovShadow(on: root)
        polishSoftRosetteLichenCrestMaterials(on: root)
    }

    private static func addRovBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRovBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRovBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softRosetteLichenCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRovStems(on root: SCNNode) {
        if root.childNode(withName: "htRovStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRovStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softRosetteLichenCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRovLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRovLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRovLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softRosetteLichenCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRovBees(on root: SCNNode) {
        if root.childNode(withName: "htRovBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRovBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softRosetteLichenCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRovDew(on root: SCNNode) {
        if root.childNode(withName: "htRovDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRovDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softRosetteLichenCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRovGrass(on root: SCNNode) {
        if root.childNode(withName: "htRovGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRovGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softRosetteLichenCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRovButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRovButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRovButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softRosetteLichenCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRovStone(on root: SCNNode) {
        if root.childNode(withName: "htRovStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRovStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softRosetteLichenCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRovSoil(on root: SCNNode) {
        if root.childNode(withName: "htRovSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRovSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRosetteLichenCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRovCloth(on root: SCNNode) {
        if root.childNode(withName: "htRovCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRovCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRosetteLichenCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRovBase(on root: SCNNode) {
        if root.childNode(withName: "htRovBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRovBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRosetteLichenCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRovShadow(on root: SCNNode) {
        if root.childNode(withName: "htRovShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRovShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRosetteLichenCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRosetteLichenCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
