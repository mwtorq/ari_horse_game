import SceneKit
import UIKit

/// Soft HT SoftShaftLabelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShaftLabelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKGHBlooms(on: root)
        addKGHStems(on: root)
        addKGHLeaves(on: root)
        addKGHBees(on: root)
        addKGHDew(on: root)
        addKGHGrass(on: root)
        addKGHButterfly(on: root)
        addKGHStone(on: root)
        addKGHSoil(on: root)
        addKGHCloth(on: root)
        addKGHBase(on: root)
        addKGHShadow(on: root)
        polishSoftShaftLabelMossCrestMaterials(on: root)
    }

    private static func addKGHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKGHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGHBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softShaftLabelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKGHStems(on root: SCNNode) {
        if root.childNode(withName: "htKGHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGHStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softShaftLabelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKGHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKGHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGHLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softShaftLabelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKGHBees(on root: SCNNode) {
        if root.childNode(withName: "htKGHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGHBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softShaftLabelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKGHDew(on root: SCNNode) {
        if root.childNode(withName: "htKGHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGHDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softShaftLabelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKGHGrass(on root: SCNNode) {
        if root.childNode(withName: "htKGHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGHGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softShaftLabelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKGHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKGHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGHButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softShaftLabelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKGHStone(on root: SCNNode) {
        if root.childNode(withName: "htKGHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGHStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softShaftLabelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKGHSoil(on root: SCNNode) {
        if root.childNode(withName: "htKGHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGHSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShaftLabelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKGHCloth(on root: SCNNode) {
        if root.childNode(withName: "htKGHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGHCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShaftLabelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKGHBase(on root: SCNNode) {
        if root.childNode(withName: "htKGHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGHBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShaftLabelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKGHShadow(on root: SCNNode) {
        if root.childNode(withName: "htKGHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGHShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShaftLabelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShaftLabelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
