import SceneKit
import UIKit

/// Soft HT SoftHalterShelfMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHalterShelfMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHSHBlooms(on: root)
        addHSHStems(on: root)
        addHSHLeaves(on: root)
        addHSHBees(on: root)
        addHSHDew(on: root)
        addHSHGrass(on: root)
        addHSHButterfly(on: root)
        addHSHStone(on: root)
        addHSHSoil(on: root)
        addHSHCloth(on: root)
        addHSHBase(on: root)
        addHSHShadow(on: root)
        polishSoftHalterShelfMossCrestMaterials(on: root)
    }

    private static func addHSHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHSHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSHBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softHalterShelfMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHSHStems(on root: SCNNode) {
        if root.childNode(withName: "htHSHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSHStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softHalterShelfMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHSHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHSHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSHLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softHalterShelfMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHSHBees(on root: SCNNode) {
        if root.childNode(withName: "htHSHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSHBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softHalterShelfMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHSHDew(on root: SCNNode) {
        if root.childNode(withName: "htHSHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSHDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softHalterShelfMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHSHGrass(on root: SCNNode) {
        if root.childNode(withName: "htHSHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSHGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softHalterShelfMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHSHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHSHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSHButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softHalterShelfMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHSHStone(on root: SCNNode) {
        if root.childNode(withName: "htHSHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSHStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softHalterShelfMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHSHSoil(on root: SCNNode) {
        if root.childNode(withName: "htHSHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSHSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHalterShelfMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHSHCloth(on root: SCNNode) {
        if root.childNode(withName: "htHSHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSHCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHalterShelfMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHSHBase(on root: SCNNode) {
        if root.childNode(withName: "htHSHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSHBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHalterShelfMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHSHShadow(on root: SCNNode) {
        if root.childNode(withName: "htHSHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSHShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHalterShelfMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHalterShelfMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
