import SceneKit
import UIKit

/// Soft HT SoftPoulardWheatCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPoulardWheatCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPkkBlooms(on: root)
        addPkkStems(on: root)
        addPkkLeaves(on: root)
        addPkkBees(on: root)
        addPkkDew(on: root)
        addPkkGrass(on: root)
        addPkkButterfly(on: root)
        addPkkStone(on: root)
        addPkkSoil(on: root)
        addPkkCloth(on: root)
        addPkkBase(on: root)
        addPkkShadow(on: root)
        polishSoftPoulardWheatCrestMaterials(on: root)
    }

    private static func addPkkBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPkkBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPkkBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPoulardWheatCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPkkStems(on root: SCNNode) {
        if root.childNode(withName: "htPkkStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPkkStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPoulardWheatCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPkkLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPkkLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPkkLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPoulardWheatCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPkkBees(on root: SCNNode) {
        if root.childNode(withName: "htPkkBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPkkBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPoulardWheatCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPkkDew(on root: SCNNode) {
        if root.childNode(withName: "htPkkDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPkkDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPoulardWheatCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPkkGrass(on root: SCNNode) {
        if root.childNode(withName: "htPkkGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPkkGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPoulardWheatCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPkkButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPkkButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPkkButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPoulardWheatCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPkkStone(on root: SCNNode) {
        if root.childNode(withName: "htPkkStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPkkStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPoulardWheatCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPkkSoil(on root: SCNNode) {
        if root.childNode(withName: "htPkkSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPkkSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPoulardWheatCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPkkCloth(on root: SCNNode) {
        if root.childNode(withName: "htPkkCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPkkCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPoulardWheatCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPkkBase(on root: SCNNode) {
        if root.childNode(withName: "htPkkBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPkkBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPoulardWheatCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPkkShadow(on root: SCNNode) {
        if root.childNode(withName: "htPkkShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPkkShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPoulardWheatCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPoulardWheatCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
