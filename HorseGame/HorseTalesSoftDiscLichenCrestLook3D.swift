import SceneKit
import UIKit

/// Soft HT SoftDiscLichenCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDiscLichenCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDitBlooms(on: root)
        addDitStems(on: root)
        addDitLeaves(on: root)
        addDitBees(on: root)
        addDitDew(on: root)
        addDitGrass(on: root)
        addDitButterfly(on: root)
        addDitStone(on: root)
        addDitSoil(on: root)
        addDitCloth(on: root)
        addDitBase(on: root)
        addDitShadow(on: root)
        polishSoftDiscLichenCrestMaterials(on: root)
    }

    private static func addDitBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDitBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDitBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softDiscLichenCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDitStems(on root: SCNNode) {
        if root.childNode(withName: "htDitStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDitStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softDiscLichenCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDitLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDitLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDitLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softDiscLichenCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDitBees(on root: SCNNode) {
        if root.childNode(withName: "htDitBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDitBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softDiscLichenCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDitDew(on root: SCNNode) {
        if root.childNode(withName: "htDitDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDitDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softDiscLichenCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDitGrass(on root: SCNNode) {
        if root.childNode(withName: "htDitGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDitGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softDiscLichenCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDitButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDitButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDitButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softDiscLichenCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDitStone(on root: SCNNode) {
        if root.childNode(withName: "htDitStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDitStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softDiscLichenCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDitSoil(on root: SCNNode) {
        if root.childNode(withName: "htDitSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDitSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDiscLichenCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDitCloth(on root: SCNNode) {
        if root.childNode(withName: "htDitCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDitCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDiscLichenCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDitBase(on root: SCNNode) {
        if root.childNode(withName: "htDitBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDitBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDiscLichenCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDitShadow(on root: SCNNode) {
        if root.childNode(withName: "htDitShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDitShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDiscLichenCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDiscLichenCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
