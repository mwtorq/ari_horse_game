import SceneKit
import UIKit

/// Soft HT SoftLinimentRubMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLinimentRubMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBTNBlooms(on: root)
        addBTNStems(on: root)
        addBTNLeaves(on: root)
        addBTNBees(on: root)
        addBTNDew(on: root)
        addBTNGrass(on: root)
        addBTNButterfly(on: root)
        addBTNStone(on: root)
        addBTNSoil(on: root)
        addBTNCloth(on: root)
        addBTNBase(on: root)
        addBTNShadow(on: root)
        polishSoftLinimentRubMossCrestMaterials(on: root)
    }

    private static func addBTNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBTNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTNBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softLinimentRubMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBTNStems(on root: SCNNode) {
        if root.childNode(withName: "htBTNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTNStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softLinimentRubMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBTNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBTNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTNLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softLinimentRubMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBTNBees(on root: SCNNode) {
        if root.childNode(withName: "htBTNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTNBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softLinimentRubMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBTNDew(on root: SCNNode) {
        if root.childNode(withName: "htBTNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTNDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softLinimentRubMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBTNGrass(on root: SCNNode) {
        if root.childNode(withName: "htBTNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTNGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softLinimentRubMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBTNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBTNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTNButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softLinimentRubMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBTNStone(on root: SCNNode) {
        if root.childNode(withName: "htBTNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTNStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softLinimentRubMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBTNSoil(on root: SCNNode) {
        if root.childNode(withName: "htBTNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTNSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLinimentRubMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBTNCloth(on root: SCNNode) {
        if root.childNode(withName: "htBTNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTNCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLinimentRubMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBTNBase(on root: SCNNode) {
        if root.childNode(withName: "htBTNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTNBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLinimentRubMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBTNShadow(on root: SCNNode) {
        if root.childNode(withName: "htBTNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTNShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLinimentRubMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLinimentRubMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
