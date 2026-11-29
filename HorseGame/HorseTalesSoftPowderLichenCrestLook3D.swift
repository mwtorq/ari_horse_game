import SceneKit
import UIKit

/// Soft HT SoftPowderLichenCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPowderLichenCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPowBlooms(on: root)
        addPowStems(on: root)
        addPowLeaves(on: root)
        addPowBees(on: root)
        addPowDew(on: root)
        addPowGrass(on: root)
        addPowButterfly(on: root)
        addPowStone(on: root)
        addPowSoil(on: root)
        addPowCloth(on: root)
        addPowBase(on: root)
        addPowShadow(on: root)
        polishSoftPowderLichenCrestMaterials(on: root)
    }

    private static func addPowBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPowBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPowBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softPowderLichenCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPowStems(on root: SCNNode) {
        if root.childNode(withName: "htPowStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPowStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softPowderLichenCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPowLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPowLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPowLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softPowderLichenCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPowBees(on root: SCNNode) {
        if root.childNode(withName: "htPowBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPowBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softPowderLichenCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPowDew(on root: SCNNode) {
        if root.childNode(withName: "htPowDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPowDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softPowderLichenCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPowGrass(on root: SCNNode) {
        if root.childNode(withName: "htPowGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPowGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softPowderLichenCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPowButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPowButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPowButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softPowderLichenCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPowStone(on root: SCNNode) {
        if root.childNode(withName: "htPowStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPowStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softPowderLichenCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPowSoil(on root: SCNNode) {
        if root.childNode(withName: "htPowSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPowSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPowderLichenCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPowCloth(on root: SCNNode) {
        if root.childNode(withName: "htPowCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPowCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPowderLichenCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPowBase(on root: SCNNode) {
        if root.childNode(withName: "htPowBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPowBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPowderLichenCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPowShadow(on root: SCNNode) {
        if root.childNode(withName: "htPowShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPowShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPowderLichenCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPowderLichenCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
