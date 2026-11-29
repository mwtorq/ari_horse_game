import SceneKit
import UIKit

/// Soft HT SoftBreastCollarSetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBreastCollarSetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBYLBlooms(on: root)
        addBYLStems(on: root)
        addBYLLeaves(on: root)
        addBYLBees(on: root)
        addBYLDew(on: root)
        addBYLGrass(on: root)
        addBYLButterfly(on: root)
        addBYLStone(on: root)
        addBYLSoil(on: root)
        addBYLCloth(on: root)
        addBYLBase(on: root)
        addBYLShadow(on: root)
        polishSoftBreastCollarSetMossCrestMaterials(on: root)
    }

    private static func addBYLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBYLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYLBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBreastCollarSetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBYLStems(on root: SCNNode) {
        if root.childNode(withName: "htBYLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYLStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBreastCollarSetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBYLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBYLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYLLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBreastCollarSetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBYLBees(on root: SCNNode) {
        if root.childNode(withName: "htBYLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYLBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBreastCollarSetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBYLDew(on root: SCNNode) {
        if root.childNode(withName: "htBYLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYLDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBreastCollarSetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBYLGrass(on root: SCNNode) {
        if root.childNode(withName: "htBYLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYLGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBreastCollarSetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBYLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBYLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYLButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBreastCollarSetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBYLStone(on root: SCNNode) {
        if root.childNode(withName: "htBYLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYLStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBreastCollarSetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBYLSoil(on root: SCNNode) {
        if root.childNode(withName: "htBYLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYLSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBreastCollarSetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBYLCloth(on root: SCNNode) {
        if root.childNode(withName: "htBYLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYLCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBreastCollarSetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBYLBase(on root: SCNNode) {
        if root.childNode(withName: "htBYLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYLBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBreastCollarSetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBYLShadow(on root: SCNNode) {
        if root.childNode(withName: "htBYLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYLShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBreastCollarSetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBreastCollarSetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
