import SceneKit
import UIKit

/// Soft HT SoftTrophySizeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrophySizeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIPHBlooms(on: root)
        addIPHStems(on: root)
        addIPHLeaves(on: root)
        addIPHBees(on: root)
        addIPHDew(on: root)
        addIPHGrass(on: root)
        addIPHButterfly(on: root)
        addIPHStone(on: root)
        addIPHSoil(on: root)
        addIPHCloth(on: root)
        addIPHBase(on: root)
        addIPHShadow(on: root)
        polishSoftTrophySizeBarnMossCrestMaterials(on: root)
    }

    private static func addIPHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIPHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPHBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrophySizeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIPHStems(on root: SCNNode) {
        if root.childNode(withName: "htIPHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPHStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrophySizeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIPHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIPHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPHLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrophySizeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIPHBees(on root: SCNNode) {
        if root.childNode(withName: "htIPHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPHBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrophySizeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIPHDew(on root: SCNNode) {
        if root.childNode(withName: "htIPHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPHDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrophySizeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIPHGrass(on root: SCNNode) {
        if root.childNode(withName: "htIPHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPHGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrophySizeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIPHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIPHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPHButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrophySizeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIPHStone(on root: SCNNode) {
        if root.childNode(withName: "htIPHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPHStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrophySizeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIPHSoil(on root: SCNNode) {
        if root.childNode(withName: "htIPHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPHSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTrophySizeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIPHCloth(on root: SCNNode) {
        if root.childNode(withName: "htIPHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPHCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTrophySizeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIPHBase(on root: SCNNode) {
        if root.childNode(withName: "htIPHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPHBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTrophySizeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIPHShadow(on root: SCNNode) {
        if root.childNode(withName: "htIPHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPHShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTrophySizeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrophySizeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
