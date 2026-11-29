import SceneKit
import UIKit

/// Soft HT SoftNeedleBlueBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNeedleBlueBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKCHBlooms(on: root)
        addKCHStems(on: root)
        addKCHLeaves(on: root)
        addKCHBees(on: root)
        addKCHDew(on: root)
        addKCHGrass(on: root)
        addKCHButterfly(on: root)
        addKCHStone(on: root)
        addKCHSoil(on: root)
        addKCHCloth(on: root)
        addKCHBase(on: root)
        addKCHShadow(on: root)
        polishSoftNeedleBlueBarnMossCrestMaterials(on: root)
    }

    private static func addKCHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKCHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCHBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softNeedleBlueBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKCHStems(on root: SCNNode) {
        if root.childNode(withName: "htKCHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCHStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softNeedleBlueBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKCHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKCHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCHLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softNeedleBlueBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKCHBees(on root: SCNNode) {
        if root.childNode(withName: "htKCHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCHBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softNeedleBlueBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKCHDew(on root: SCNNode) {
        if root.childNode(withName: "htKCHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCHDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softNeedleBlueBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKCHGrass(on root: SCNNode) {
        if root.childNode(withName: "htKCHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCHGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softNeedleBlueBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKCHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKCHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCHButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softNeedleBlueBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKCHStone(on root: SCNNode) {
        if root.childNode(withName: "htKCHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCHStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softNeedleBlueBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKCHSoil(on root: SCNNode) {
        if root.childNode(withName: "htKCHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCHSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNeedleBlueBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKCHCloth(on root: SCNNode) {
        if root.childNode(withName: "htKCHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCHCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNeedleBlueBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKCHBase(on root: SCNNode) {
        if root.childNode(withName: "htKCHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCHBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNeedleBlueBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKCHShadow(on root: SCNNode) {
        if root.childNode(withName: "htKCHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCHShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNeedleBlueBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNeedleBlueBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
