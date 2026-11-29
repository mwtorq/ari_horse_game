import SceneKit
import UIKit

/// Soft HT SoftDragHarrowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDragHarrowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBZXBlooms(on: root)
        addBZXStems(on: root)
        addBZXLeaves(on: root)
        addBZXBees(on: root)
        addBZXDew(on: root)
        addBZXGrass(on: root)
        addBZXButterfly(on: root)
        addBZXStone(on: root)
        addBZXSoil(on: root)
        addBZXCloth(on: root)
        addBZXBase(on: root)
        addBZXShadow(on: root)
        polishSoftDragHarrowMossCrestMaterials(on: root)
    }

    private static func addBZXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBZXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZXBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softDragHarrowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBZXStems(on root: SCNNode) {
        if root.childNode(withName: "htBZXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZXStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softDragHarrowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBZXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBZXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZXLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softDragHarrowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBZXBees(on root: SCNNode) {
        if root.childNode(withName: "htBZXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZXBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softDragHarrowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBZXDew(on root: SCNNode) {
        if root.childNode(withName: "htBZXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZXDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softDragHarrowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBZXGrass(on root: SCNNode) {
        if root.childNode(withName: "htBZXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZXGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softDragHarrowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBZXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBZXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZXButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softDragHarrowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBZXStone(on root: SCNNode) {
        if root.childNode(withName: "htBZXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZXStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softDragHarrowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBZXSoil(on root: SCNNode) {
        if root.childNode(withName: "htBZXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZXSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDragHarrowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBZXCloth(on root: SCNNode) {
        if root.childNode(withName: "htBZXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZXCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDragHarrowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBZXBase(on root: SCNNode) {
        if root.childNode(withName: "htBZXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZXBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDragHarrowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBZXShadow(on root: SCNNode) {
        if root.childNode(withName: "htBZXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZXShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDragHarrowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDragHarrowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
