import SceneKit
import UIKit

/// Soft HT SoftChalkPrairieCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChalkPrairieCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addChkBlooms(on: root)
        addChkStems(on: root)
        addChkLeaves(on: root)
        addChkBees(on: root)
        addChkDew(on: root)
        addChkGrass(on: root)
        addChkButterfly(on: root)
        addChkStone(on: root)
        addChkSoil(on: root)
        addChkCloth(on: root)
        addChkBase(on: root)
        addChkShadow(on: root)
        polishSoftChalkPrairieCrestMaterials(on: root)
    }

    private static func addChkBlooms(on root: SCNNode) {
        if root.childNode(withName: "htChkBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChkBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softChalkPrairieCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addChkStems(on root: SCNNode) {
        if root.childNode(withName: "htChkStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChkStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softChalkPrairieCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addChkLeaves(on root: SCNNode) {
        if root.childNode(withName: "htChkLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChkLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softChalkPrairieCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addChkBees(on root: SCNNode) {
        if root.childNode(withName: "htChkBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChkBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softChalkPrairieCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addChkDew(on root: SCNNode) {
        if root.childNode(withName: "htChkDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChkDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softChalkPrairieCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addChkGrass(on root: SCNNode) {
        if root.childNode(withName: "htChkGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChkGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softChalkPrairieCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addChkButterfly(on root: SCNNode) {
        if root.childNode(withName: "htChkButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChkButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softChalkPrairieCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addChkStone(on root: SCNNode) {
        if root.childNode(withName: "htChkStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChkStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softChalkPrairieCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addChkSoil(on root: SCNNode) {
        if root.childNode(withName: "htChkSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChkSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softChalkPrairieCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addChkCloth(on root: SCNNode) {
        if root.childNode(withName: "htChkCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChkCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softChalkPrairieCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addChkBase(on root: SCNNode) {
        if root.childNode(withName: "htChkBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChkBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softChalkPrairieCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addChkShadow(on root: SCNNode) {
        if root.childNode(withName: "htChkShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChkShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softChalkPrairieCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChalkPrairieCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
