import SceneKit
import UIKit

/// Soft HT SoftTitmouseBoxMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTitmouseBoxMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBHHBlooms(on: root)
        addBHHStems(on: root)
        addBHHLeaves(on: root)
        addBHHBees(on: root)
        addBHHDew(on: root)
        addBHHGrass(on: root)
        addBHHButterfly(on: root)
        addBHHStone(on: root)
        addBHHSoil(on: root)
        addBHHCloth(on: root)
        addBHHBase(on: root)
        addBHHShadow(on: root)
        polishSoftTitmouseBoxMossCrestMaterials(on: root)
    }

    private static func addBHHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBHHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHHBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softTitmouseBoxMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBHHStems(on root: SCNNode) {
        if root.childNode(withName: "htBHHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHHStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softTitmouseBoxMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBHHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBHHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHHLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softTitmouseBoxMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBHHBees(on root: SCNNode) {
        if root.childNode(withName: "htBHHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHHBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softTitmouseBoxMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBHHDew(on root: SCNNode) {
        if root.childNode(withName: "htBHHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHHDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softTitmouseBoxMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBHHGrass(on root: SCNNode) {
        if root.childNode(withName: "htBHHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHHGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softTitmouseBoxMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBHHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBHHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHHButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softTitmouseBoxMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBHHStone(on root: SCNNode) {
        if root.childNode(withName: "htBHHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHHStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softTitmouseBoxMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBHHSoil(on root: SCNNode) {
        if root.childNode(withName: "htBHHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHHSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTitmouseBoxMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBHHCloth(on root: SCNNode) {
        if root.childNode(withName: "htBHHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHHCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTitmouseBoxMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBHHBase(on root: SCNNode) {
        if root.childNode(withName: "htBHHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHHBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTitmouseBoxMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBHHShadow(on root: SCNNode) {
        if root.childNode(withName: "htBHHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHHShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTitmouseBoxMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTitmouseBoxMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
