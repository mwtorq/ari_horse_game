import SceneKit
import UIKit

/// Soft HT SoftScuppernongRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScuppernongRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAMHBlooms(on: root)
        addAMHStems(on: root)
        addAMHLeaves(on: root)
        addAMHBees(on: root)
        addAMHDew(on: root)
        addAMHGrass(on: root)
        addAMHButterfly(on: root)
        addAMHStone(on: root)
        addAMHSoil(on: root)
        addAMHCloth(on: root)
        addAMHBase(on: root)
        addAMHShadow(on: root)
        polishSoftScuppernongRowMossCrestMaterials(on: root)
    }

    private static func addAMHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAMHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMHBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softScuppernongRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAMHStems(on root: SCNNode) {
        if root.childNode(withName: "htAMHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMHStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softScuppernongRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAMHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAMHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMHLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softScuppernongRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAMHBees(on root: SCNNode) {
        if root.childNode(withName: "htAMHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMHBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softScuppernongRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAMHDew(on root: SCNNode) {
        if root.childNode(withName: "htAMHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMHDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softScuppernongRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAMHGrass(on root: SCNNode) {
        if root.childNode(withName: "htAMHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMHGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softScuppernongRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAMHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAMHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMHButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softScuppernongRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAMHStone(on root: SCNNode) {
        if root.childNode(withName: "htAMHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMHStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softScuppernongRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAMHSoil(on root: SCNNode) {
        if root.childNode(withName: "htAMHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMHSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softScuppernongRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAMHCloth(on root: SCNNode) {
        if root.childNode(withName: "htAMHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMHCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softScuppernongRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAMHBase(on root: SCNNode) {
        if root.childNode(withName: "htAMHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMHBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softScuppernongRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAMHShadow(on root: SCNNode) {
        if root.childNode(withName: "htAMHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMHShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softScuppernongRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScuppernongRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
