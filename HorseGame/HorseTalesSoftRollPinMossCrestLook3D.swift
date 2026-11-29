import SceneKit
import UIKit

/// Soft HT SoftRollPinMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRollPinMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCQHBlooms(on: root)
        addCQHStems(on: root)
        addCQHLeaves(on: root)
        addCQHBees(on: root)
        addCQHDew(on: root)
        addCQHGrass(on: root)
        addCQHButterfly(on: root)
        addCQHStone(on: root)
        addCQHSoil(on: root)
        addCQHCloth(on: root)
        addCQHBase(on: root)
        addCQHShadow(on: root)
        polishSoftRollPinMossCrestMaterials(on: root)
    }

    private static func addCQHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCQHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQHBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softRollPinMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCQHStems(on root: SCNNode) {
        if root.childNode(withName: "htCQHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQHStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softRollPinMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCQHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCQHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQHLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softRollPinMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCQHBees(on root: SCNNode) {
        if root.childNode(withName: "htCQHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQHBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softRollPinMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCQHDew(on root: SCNNode) {
        if root.childNode(withName: "htCQHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQHDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softRollPinMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCQHGrass(on root: SCNNode) {
        if root.childNode(withName: "htCQHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQHGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softRollPinMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCQHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCQHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQHButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softRollPinMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCQHStone(on root: SCNNode) {
        if root.childNode(withName: "htCQHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQHStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softRollPinMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCQHSoil(on root: SCNNode) {
        if root.childNode(withName: "htCQHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQHSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRollPinMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCQHCloth(on root: SCNNode) {
        if root.childNode(withName: "htCQHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQHCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRollPinMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCQHBase(on root: SCNNode) {
        if root.childNode(withName: "htCQHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQHBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRollPinMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCQHShadow(on root: SCNNode) {
        if root.childNode(withName: "htCQHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQHShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRollPinMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRollPinMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
