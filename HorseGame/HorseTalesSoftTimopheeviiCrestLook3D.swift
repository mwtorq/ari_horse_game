import SceneKit
import UIKit

/// Soft HT SoftTimopheeviiCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTimopheeviiCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTkkBlooms(on: root)
        addTkkStems(on: root)
        addTkkLeaves(on: root)
        addTkkBees(on: root)
        addTkkDew(on: root)
        addTkkGrass(on: root)
        addTkkButterfly(on: root)
        addTkkStone(on: root)
        addTkkSoil(on: root)
        addTkkCloth(on: root)
        addTkkBase(on: root)
        addTkkShadow(on: root)
        polishSoftTimopheeviiCrestMaterials(on: root)
    }

    private static func addTkkBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTkkBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTkkBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softTimopheeviiCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTkkStems(on root: SCNNode) {
        if root.childNode(withName: "htTkkStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTkkStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softTimopheeviiCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTkkLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTkkLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTkkLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softTimopheeviiCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTkkBees(on root: SCNNode) {
        if root.childNode(withName: "htTkkBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTkkBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softTimopheeviiCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTkkDew(on root: SCNNode) {
        if root.childNode(withName: "htTkkDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTkkDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softTimopheeviiCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTkkGrass(on root: SCNNode) {
        if root.childNode(withName: "htTkkGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTkkGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softTimopheeviiCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTkkButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTkkButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTkkButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softTimopheeviiCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTkkStone(on root: SCNNode) {
        if root.childNode(withName: "htTkkStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTkkStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softTimopheeviiCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTkkSoil(on root: SCNNode) {
        if root.childNode(withName: "htTkkSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTkkSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTimopheeviiCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTkkCloth(on root: SCNNode) {
        if root.childNode(withName: "htTkkCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTkkCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTimopheeviiCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTkkBase(on root: SCNNode) {
        if root.childNode(withName: "htTkkBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTkkBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTimopheeviiCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTkkShadow(on root: SCNNode) {
        if root.childNode(withName: "htTkkShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTkkShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTimopheeviiCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTimopheeviiCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
