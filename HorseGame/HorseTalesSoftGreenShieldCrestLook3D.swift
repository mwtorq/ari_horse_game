import SceneKit
import UIKit

/// Soft HT SoftGreenShieldCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGreenShieldCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGrfBlooms(on: root)
        addGrfStems(on: root)
        addGrfLeaves(on: root)
        addGrfBees(on: root)
        addGrfDew(on: root)
        addGrfGrass(on: root)
        addGrfButterfly(on: root)
        addGrfStone(on: root)
        addGrfSoil(on: root)
        addGrfCloth(on: root)
        addGrfBase(on: root)
        addGrfShadow(on: root)
        polishSoftGreenShieldCrestMaterials(on: root)
    }

    private static func addGrfBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGrfBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGrfBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softGreenShieldCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGrfStems(on root: SCNNode) {
        if root.childNode(withName: "htGrfStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGrfStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softGreenShieldCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGrfLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGrfLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGrfLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softGreenShieldCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGrfBees(on root: SCNNode) {
        if root.childNode(withName: "htGrfBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGrfBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softGreenShieldCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGrfDew(on root: SCNNode) {
        if root.childNode(withName: "htGrfDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGrfDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softGreenShieldCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGrfGrass(on root: SCNNode) {
        if root.childNode(withName: "htGrfGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGrfGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softGreenShieldCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGrfButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGrfButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGrfButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softGreenShieldCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGrfStone(on root: SCNNode) {
        if root.childNode(withName: "htGrfStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGrfStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softGreenShieldCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGrfSoil(on root: SCNNode) {
        if root.childNode(withName: "htGrfSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGrfSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGreenShieldCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGrfCloth(on root: SCNNode) {
        if root.childNode(withName: "htGrfCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGrfCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGreenShieldCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGrfBase(on root: SCNNode) {
        if root.childNode(withName: "htGrfBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGrfBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGreenShieldCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGrfShadow(on root: SCNNode) {
        if root.childNode(withName: "htGrfShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGrfShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGreenShieldCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGreenShieldCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
