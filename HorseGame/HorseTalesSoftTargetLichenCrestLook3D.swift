import SceneKit
import UIKit

/// Soft HT SoftTargetLichenCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTargetLichenCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTatBlooms(on: root)
        addTatStems(on: root)
        addTatLeaves(on: root)
        addTatBees(on: root)
        addTatDew(on: root)
        addTatGrass(on: root)
        addTatButterfly(on: root)
        addTatStone(on: root)
        addTatSoil(on: root)
        addTatCloth(on: root)
        addTatBase(on: root)
        addTatShadow(on: root)
        polishSoftTargetLichenCrestMaterials(on: root)
    }

    private static func addTatBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTatBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTatBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softTargetLichenCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTatStems(on root: SCNNode) {
        if root.childNode(withName: "htTatStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTatStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softTargetLichenCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTatLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTatLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTatLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softTargetLichenCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTatBees(on root: SCNNode) {
        if root.childNode(withName: "htTatBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTatBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softTargetLichenCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTatDew(on root: SCNNode) {
        if root.childNode(withName: "htTatDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTatDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softTargetLichenCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTatGrass(on root: SCNNode) {
        if root.childNode(withName: "htTatGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTatGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softTargetLichenCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTatButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTatButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTatButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softTargetLichenCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTatStone(on root: SCNNode) {
        if root.childNode(withName: "htTatStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTatStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softTargetLichenCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTatSoil(on root: SCNNode) {
        if root.childNode(withName: "htTatSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTatSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTargetLichenCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTatCloth(on root: SCNNode) {
        if root.childNode(withName: "htTatCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTatCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTargetLichenCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTatBase(on root: SCNNode) {
        if root.childNode(withName: "htTatBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTatBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTargetLichenCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTatShadow(on root: SCNNode) {
        if root.childNode(withName: "htTatShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTatShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTargetLichenCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTargetLichenCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
