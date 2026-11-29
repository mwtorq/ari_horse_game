import SceneKit
import UIKit

/// Soft HT SoftRidgeBlazingCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRidgeBlazingCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addRdgBlooms(on: root)
        addRdgStems(on: root)
        addRdgLeaves(on: root)
        addRdgBees(on: root)
        addRdgDew(on: root)
        addRdgGrass(on: root)
        addRdgButterfly(on: root)
        addRdgStone(on: root)
        addRdgSoil(on: root)
        addRdgCloth(on: root)
        addRdgBase(on: root)
        addRdgShadow(on: root)
        polishSoftRidgeBlazingCrestMaterials(on: root)
    }

    private static func addRdgBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRdgBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRdgBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softRidgeBlazingCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRdgStems(on root: SCNNode) {
        if root.childNode(withName: "htRdgStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRdgStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softRidgeBlazingCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRdgLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRdgLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRdgLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softRidgeBlazingCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRdgBees(on root: SCNNode) {
        if root.childNode(withName: "htRdgBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRdgBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softRidgeBlazingCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRdgDew(on root: SCNNode) {
        if root.childNode(withName: "htRdgDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRdgDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softRidgeBlazingCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRdgGrass(on root: SCNNode) {
        if root.childNode(withName: "htRdgGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRdgGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softRidgeBlazingCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRdgButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRdgButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRdgButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softRidgeBlazingCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRdgStone(on root: SCNNode) {
        if root.childNode(withName: "htRdgStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRdgStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softRidgeBlazingCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRdgSoil(on root: SCNNode) {
        if root.childNode(withName: "htRdgSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRdgSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRidgeBlazingCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRdgCloth(on root: SCNNode) {
        if root.childNode(withName: "htRdgCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRdgCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRidgeBlazingCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRdgBase(on root: SCNNode) {
        if root.childNode(withName: "htRdgBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRdgBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRidgeBlazingCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRdgShadow(on root: SCNNode) {
        if root.childNode(withName: "htRdgShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRdgShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRidgeBlazingCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRidgeBlazingCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
