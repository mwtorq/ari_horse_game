import SceneKit
import UIKit

/// Soft HT SoftVavilovWheatCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftVavilovWheatCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addQkkBlooms(on: root)
        addQkkStems(on: root)
        addQkkLeaves(on: root)
        addQkkBees(on: root)
        addQkkDew(on: root)
        addQkkGrass(on: root)
        addQkkButterfly(on: root)
        addQkkStone(on: root)
        addQkkSoil(on: root)
        addQkkCloth(on: root)
        addQkkBase(on: root)
        addQkkShadow(on: root)
        polishSoftVavilovWheatCrestMaterials(on: root)
    }

    private static func addQkkBlooms(on root: SCNNode) {
        if root.childNode(withName: "htQkkBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQkkBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softVavilovWheatCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQkkStems(on root: SCNNode) {
        if root.childNode(withName: "htQkkStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQkkStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softVavilovWheatCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQkkLeaves(on root: SCNNode) {
        if root.childNode(withName: "htQkkLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQkkLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softVavilovWheatCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addQkkBees(on root: SCNNode) {
        if root.childNode(withName: "htQkkBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQkkBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softVavilovWheatCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQkkDew(on root: SCNNode) {
        if root.childNode(withName: "htQkkDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQkkDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softVavilovWheatCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addQkkGrass(on root: SCNNode) {
        if root.childNode(withName: "htQkkGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQkkGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softVavilovWheatCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addQkkButterfly(on root: SCNNode) {
        if root.childNode(withName: "htQkkButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQkkButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softVavilovWheatCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQkkStone(on root: SCNNode) {
        if root.childNode(withName: "htQkkStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQkkStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softVavilovWheatCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQkkSoil(on root: SCNNode) {
        if root.childNode(withName: "htQkkSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQkkSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softVavilovWheatCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQkkCloth(on root: SCNNode) {
        if root.childNode(withName: "htQkkCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQkkCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softVavilovWheatCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQkkBase(on root: SCNNode) {
        if root.childNode(withName: "htQkkBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQkkBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softVavilovWheatCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQkkShadow(on root: SCNNode) {
        if root.childNode(withName: "htQkkShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQkkShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softVavilovWheatCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftVavilovWheatCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
