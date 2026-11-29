import SceneKit
import UIKit

/// Soft HT SoftRivetWheatCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRivetWheatCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addNkkBlooms(on: root)
        addNkkStems(on: root)
        addNkkLeaves(on: root)
        addNkkBees(on: root)
        addNkkDew(on: root)
        addNkkGrass(on: root)
        addNkkButterfly(on: root)
        addNkkStone(on: root)
        addNkkSoil(on: root)
        addNkkCloth(on: root)
        addNkkBase(on: root)
        addNkkShadow(on: root)
        polishSoftRivetWheatCrestMaterials(on: root)
    }

    private static func addNkkBlooms(on root: SCNNode) {
        if root.childNode(withName: "htNkkBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNkkBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softRivetWheatCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNkkStems(on root: SCNNode) {
        if root.childNode(withName: "htNkkStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNkkStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softRivetWheatCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNkkLeaves(on root: SCNNode) {
        if root.childNode(withName: "htNkkLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNkkLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softRivetWheatCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addNkkBees(on root: SCNNode) {
        if root.childNode(withName: "htNkkBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNkkBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softRivetWheatCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNkkDew(on root: SCNNode) {
        if root.childNode(withName: "htNkkDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNkkDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softRivetWheatCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addNkkGrass(on root: SCNNode) {
        if root.childNode(withName: "htNkkGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNkkGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softRivetWheatCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addNkkButterfly(on root: SCNNode) {
        if root.childNode(withName: "htNkkButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNkkButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softRivetWheatCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNkkStone(on root: SCNNode) {
        if root.childNode(withName: "htNkkStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNkkStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softRivetWheatCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNkkSoil(on root: SCNNode) {
        if root.childNode(withName: "htNkkSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNkkSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRivetWheatCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNkkCloth(on root: SCNNode) {
        if root.childNode(withName: "htNkkCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNkkCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRivetWheatCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNkkBase(on root: SCNNode) {
        if root.childNode(withName: "htNkkBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNkkBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRivetWheatCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNkkShadow(on root: SCNNode) {
        if root.childNode(withName: "htNkkShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNkkShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRivetWheatCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRivetWheatCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
