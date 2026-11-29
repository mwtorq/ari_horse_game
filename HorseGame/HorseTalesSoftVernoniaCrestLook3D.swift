import SceneKit
import UIKit

/// Soft HT SoftVernoniaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftVernoniaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addVncBlooms(on: root)
        addVncStems(on: root)
        addVncLeaves(on: root)
        addVncBees(on: root)
        addVncDew(on: root)
        addVncGrass(on: root)
        addVncButterfly(on: root)
        addVncStone(on: root)
        addVncSoil(on: root)
        addVncCloth(on: root)
        addVncBase(on: root)
        addVncShadow(on: root)
        polishSoftVernoniaCrestMaterials(on: root)
    }

    private static func addVncBlooms(on root: SCNNode) {
        if root.childNode(withName: "htVncBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVncBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softVernoniaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVncStems(on root: SCNNode) {
        if root.childNode(withName: "htVncStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVncStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softVernoniaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVncLeaves(on root: SCNNode) {
        if root.childNode(withName: "htVncLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVncLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softVernoniaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addVncBees(on root: SCNNode) {
        if root.childNode(withName: "htVncBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVncBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softVernoniaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVncDew(on root: SCNNode) {
        if root.childNode(withName: "htVncDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVncDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softVernoniaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addVncGrass(on root: SCNNode) {
        if root.childNode(withName: "htVncGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVncGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softVernoniaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addVncButterfly(on root: SCNNode) {
        if root.childNode(withName: "htVncButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVncButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softVernoniaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVncStone(on root: SCNNode) {
        if root.childNode(withName: "htVncStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVncStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softVernoniaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVncSoil(on root: SCNNode) {
        if root.childNode(withName: "htVncSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVncSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softVernoniaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVncCloth(on root: SCNNode) {
        if root.childNode(withName: "htVncCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVncCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softVernoniaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVncBase(on root: SCNNode) {
        if root.childNode(withName: "htVncBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVncBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softVernoniaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVncShadow(on root: SCNNode) {
        if root.childNode(withName: "htVncShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVncShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softVernoniaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftVernoniaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
