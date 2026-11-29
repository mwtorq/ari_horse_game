import SceneKit
import UIKit

/// Soft HT SoftPaleLichenCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPaleLichenCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPalBlooms(on: root)
        addPalStems(on: root)
        addPalLeaves(on: root)
        addPalBees(on: root)
        addPalDew(on: root)
        addPalGrass(on: root)
        addPalButterfly(on: root)
        addPalStone(on: root)
        addPalSoil(on: root)
        addPalCloth(on: root)
        addPalBase(on: root)
        addPalShadow(on: root)
        polishSoftPaleLichenCrestMaterials(on: root)
    }

    private static func addPalBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPalBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPalBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softPaleLichenCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPalStems(on root: SCNNode) {
        if root.childNode(withName: "htPalStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPalStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softPaleLichenCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPalLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPalLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPalLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softPaleLichenCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPalBees(on root: SCNNode) {
        if root.childNode(withName: "htPalBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPalBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softPaleLichenCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPalDew(on root: SCNNode) {
        if root.childNode(withName: "htPalDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPalDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softPaleLichenCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPalGrass(on root: SCNNode) {
        if root.childNode(withName: "htPalGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPalGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softPaleLichenCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPalButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPalButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPalButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softPaleLichenCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPalStone(on root: SCNNode) {
        if root.childNode(withName: "htPalStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPalStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softPaleLichenCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPalSoil(on root: SCNNode) {
        if root.childNode(withName: "htPalSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPalSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPaleLichenCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPalCloth(on root: SCNNode) {
        if root.childNode(withName: "htPalCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPalCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPaleLichenCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPalBase(on root: SCNNode) {
        if root.childNode(withName: "htPalBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPalBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPaleLichenCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPalShadow(on root: SCNNode) {
        if root.childNode(withName: "htPalShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPalShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPaleLichenCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPaleLichenCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
