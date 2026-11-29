import SceneKit
import UIKit

/// Soft HT Pasqueflower accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesPasqueflowerLook3D {

    static func applyAll(on root: SCNNode) {
        addPqfBlooms(on: root)
        addPqfStems(on: root)
        addPqfLeaves(on: root)
        addPqfBees(on: root)
        addPqfDew(on: root)
        addPqfGrass(on: root)
        addPqfButterfly(on: root)
        addPqfStone(on: root)
        addPqfSoil(on: root)
        addPqfCloth(on: root)
        addPqfBase(on: root)
        addPqfShadow(on: root)
        polishPasqueflowerMaterials(on: root)
    }

    private static func addPqfBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPqfBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqfBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.pasqueflowerBloom(index: i)
            b.position = SCNVector3(p.x + -0.5 + Float(i % 4) * 0.12, 0.12, p.z + -0.4 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPqfStems(on root: SCNNode) {
        if root.childNode(withName: "htPqfStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqfStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.pasqueflowerStem(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i % 4) * 0.12, 0.06, p.z + -0.4 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPqfLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPqfLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqfLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.pasqueflowerLeaf(index: i)
            l.position = SCNVector3(p.x + -0.55 + Float(i) * 0.12, 0.15, p.z + -0.45)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPqfBees(on root: SCNNode) {
        if root.childNode(withName: "htPqfBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqfBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.pasqueflowerBee(index: i)
            b.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.2, p.z + -0.3)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPqfDew(on root: SCNNode) {
        if root.childNode(withName: "htPqfDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqfDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.pasqueflowerDew(index: i)
            d.position = SCNVector3(p.x + -0.45 + Float(i) * 0.08, 0.07, p.z + -0.35)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPqfGrass(on root: SCNNode) {
        if root.childNode(withName: "htPqfGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqfGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.pasqueflowerGrass(index: i)
            g.position = SCNVector3(p.x + -0.6 + Float(i) * 0.1, 0.14, p.z + -0.5)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPqfButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPqfButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqfButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.pasqueflowerButterfly(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i) * 0.2, 0.26, p.z + -0.25)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPqfStone(on root: SCNNode) {
        if root.childNode(withName: "htPqfStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqfStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.pasqueflowerStone(index: i)
            st.position = SCNVector3(p.x + -0.65 + Float(i) * 0.18, 0.05, p.z + -0.25)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPqfSoil(on root: SCNNode) {
        if root.childNode(withName: "htPqfSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqfSoil"
        let p = WorldCoords3D.place(.pasture)
        let so = GeometryKit3D.pasqueflowerSoil()
        so.position = SCNVector3(p.x + -0.35, 0.03, p.z + -0.35)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addPqfCloth(on root: SCNNode) {
        if root.childNode(withName: "htPqfCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqfCloth"
        let p = WorldCoords3D.place(.pasture)
        let c = GeometryKit3D.pasqueflowerCloth()
        c.position = SCNVector3(p.x + -0.35, 0.04, p.z + -0.35)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addPqfBase(on root: SCNNode) {
        if root.childNode(withName: "htPqfBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqfBase"
        let p = WorldCoords3D.place(.pasture)
        let b = GeometryKit3D.pasqueflowerBase()
        b.position = SCNVector3(p.x + -0.35, 0.01, p.z + -0.35)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addPqfShadow(on root: SCNNode) {
        if root.childNode(withName: "htPqfShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqfShadow"
        let p = WorldCoords3D.place(.pasture)
        let sh = GeometryKit3D.pasqueflowerShadow()
        sh.position = SCNVector3(p.x + -0.35, 0.005, p.z + -0.35)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishPasqueflowerMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
