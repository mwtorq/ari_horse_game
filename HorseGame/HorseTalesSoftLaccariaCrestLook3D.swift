import SceneKit
import UIKit

/// Soft HT SoftLaccariaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLaccariaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPooBlooms(on: root)
        addPooStems(on: root)
        addPooLeaves(on: root)
        addPooBees(on: root)
        addPooDew(on: root)
        addPooGrass(on: root)
        addPooButterfly(on: root)
        addPooStone(on: root)
        addPooSoil(on: root)
        addPooCloth(on: root)
        addPooBase(on: root)
        addPooShadow(on: root)
        polishSoftLaccariaCrestMaterials(on: root)
    }

    private static func addPooBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPooBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPooBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softLaccariaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPooStems(on root: SCNNode) {
        if root.childNode(withName: "htPooStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPooStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softLaccariaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPooLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPooLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPooLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softLaccariaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPooBees(on root: SCNNode) {
        if root.childNode(withName: "htPooBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPooBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softLaccariaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPooDew(on root: SCNNode) {
        if root.childNode(withName: "htPooDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPooDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softLaccariaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPooGrass(on root: SCNNode) {
        if root.childNode(withName: "htPooGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPooGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softLaccariaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPooButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPooButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPooButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softLaccariaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPooStone(on root: SCNNode) {
        if root.childNode(withName: "htPooStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPooStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softLaccariaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPooSoil(on root: SCNNode) {
        if root.childNode(withName: "htPooSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPooSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLaccariaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPooCloth(on root: SCNNode) {
        if root.childNode(withName: "htPooCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPooCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLaccariaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPooBase(on root: SCNNode) {
        if root.childNode(withName: "htPooBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPooBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLaccariaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPooShadow(on root: SCNNode) {
        if root.childNode(withName: "htPooShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPooShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLaccariaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLaccariaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
