import SceneKit
import UIKit

/// Soft HT SoftPrairieBlazing accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPrairieBlazingLook3D {

    static func applyAll(on root: SCNNode) {
        addPblBlooms(on: root)
        addPblStems(on: root)
        addPblLeaves(on: root)
        addPblBees(on: root)
        addPblDew(on: root)
        addPblGrass(on: root)
        addPblButterfly(on: root)
        addPblStone(on: root)
        addPblSoil(on: root)
        addPblCloth(on: root)
        addPblBase(on: root)
        addPblShadow(on: root)
        polishSoftPrairieBlazingMaterials(on: root)
    }

    private static func addPblBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPblBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPblBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softPrairieBlazingBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPblStems(on root: SCNNode) {
        if root.childNode(withName: "htPblStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPblStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softPrairieBlazingStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPblLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPblLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPblLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softPrairieBlazingLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPblBees(on root: SCNNode) {
        if root.childNode(withName: "htPblBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPblBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softPrairieBlazingBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPblDew(on root: SCNNode) {
        if root.childNode(withName: "htPblDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPblDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softPrairieBlazingDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPblGrass(on root: SCNNode) {
        if root.childNode(withName: "htPblGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPblGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softPrairieBlazingGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPblButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPblButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPblButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softPrairieBlazingButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPblStone(on root: SCNNode) {
        if root.childNode(withName: "htPblStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPblStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softPrairieBlazingStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPblSoil(on root: SCNNode) {
        if root.childNode(withName: "htPblSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPblSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPrairieBlazingSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPblCloth(on root: SCNNode) {
        if root.childNode(withName: "htPblCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPblCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPrairieBlazingCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPblBase(on root: SCNNode) {
        if root.childNode(withName: "htPblBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPblBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPrairieBlazingBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPblShadow(on root: SCNNode) {
        if root.childNode(withName: "htPblShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPblShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPrairieBlazingShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPrairieBlazingMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
