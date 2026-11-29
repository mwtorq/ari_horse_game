import SceneKit
import UIKit

/// Soft HT SoftKhorasanCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftKhorasanCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSkkBlooms(on: root)
        addSkkStems(on: root)
        addSkkLeaves(on: root)
        addSkkBees(on: root)
        addSkkDew(on: root)
        addSkkGrass(on: root)
        addSkkButterfly(on: root)
        addSkkStone(on: root)
        addSkkSoil(on: root)
        addSkkCloth(on: root)
        addSkkBase(on: root)
        addSkkShadow(on: root)
        polishSoftKhorasanCrestMaterials(on: root)
    }

    private static func addSkkBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSkkBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkkBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softKhorasanCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSkkStems(on root: SCNNode) {
        if root.childNode(withName: "htSkkStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkkStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softKhorasanCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSkkLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSkkLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkkLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softKhorasanCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSkkBees(on root: SCNNode) {
        if root.childNode(withName: "htSkkBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkkBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softKhorasanCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSkkDew(on root: SCNNode) {
        if root.childNode(withName: "htSkkDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkkDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softKhorasanCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSkkGrass(on root: SCNNode) {
        if root.childNode(withName: "htSkkGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkkGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softKhorasanCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSkkButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSkkButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkkButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softKhorasanCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSkkStone(on root: SCNNode) {
        if root.childNode(withName: "htSkkStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkkStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softKhorasanCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSkkSoil(on root: SCNNode) {
        if root.childNode(withName: "htSkkSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkkSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softKhorasanCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSkkCloth(on root: SCNNode) {
        if root.childNode(withName: "htSkkCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkkCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softKhorasanCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSkkBase(on root: SCNNode) {
        if root.childNode(withName: "htSkkBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkkBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softKhorasanCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSkkShadow(on root: SCNNode) {
        if root.childNode(withName: "htSkkShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkkShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softKhorasanCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftKhorasanCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
