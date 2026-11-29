import SceneKit
import UIKit

/// Soft HT SoftRuntsShowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRuntsShowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBQLBlooms(on: root)
        addBQLStems(on: root)
        addBQLLeaves(on: root)
        addBQLBees(on: root)
        addBQLDew(on: root)
        addBQLGrass(on: root)
        addBQLButterfly(on: root)
        addBQLStone(on: root)
        addBQLSoil(on: root)
        addBQLCloth(on: root)
        addBQLBase(on: root)
        addBQLShadow(on: root)
        polishSoftRuntsShowMossCrestMaterials(on: root)
    }

    private static func addBQLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBQLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQLBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softRuntsShowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBQLStems(on root: SCNNode) {
        if root.childNode(withName: "htBQLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQLStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softRuntsShowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBQLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBQLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQLLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softRuntsShowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBQLBees(on root: SCNNode) {
        if root.childNode(withName: "htBQLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQLBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softRuntsShowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBQLDew(on root: SCNNode) {
        if root.childNode(withName: "htBQLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQLDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softRuntsShowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBQLGrass(on root: SCNNode) {
        if root.childNode(withName: "htBQLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQLGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softRuntsShowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBQLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBQLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQLButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softRuntsShowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBQLStone(on root: SCNNode) {
        if root.childNode(withName: "htBQLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQLStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softRuntsShowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBQLSoil(on root: SCNNode) {
        if root.childNode(withName: "htBQLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQLSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRuntsShowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBQLCloth(on root: SCNNode) {
        if root.childNode(withName: "htBQLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQLCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRuntsShowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBQLBase(on root: SCNNode) {
        if root.childNode(withName: "htBQLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQLBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRuntsShowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBQLShadow(on root: SCNNode) {
        if root.childNode(withName: "htBQLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQLShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRuntsShowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRuntsShowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
