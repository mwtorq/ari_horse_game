import SceneKit
import UIKit

/// Soft HT SoftSaddleCinchBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSaddleCinchBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHPHBlooms(on: root)
        addHPHStems(on: root)
        addHPHLeaves(on: root)
        addHPHBees(on: root)
        addHPHDew(on: root)
        addHPHGrass(on: root)
        addHPHButterfly(on: root)
        addHPHStone(on: root)
        addHPHSoil(on: root)
        addHPHCloth(on: root)
        addHPHBase(on: root)
        addHPHShadow(on: root)
        polishSoftSaddleCinchBarnMossCrestMaterials(on: root)
    }

    private static func addHPHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHPHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPHBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softSaddleCinchBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHPHStems(on root: SCNNode) {
        if root.childNode(withName: "htHPHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPHStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softSaddleCinchBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHPHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHPHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPHLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softSaddleCinchBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHPHBees(on root: SCNNode) {
        if root.childNode(withName: "htHPHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPHBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softSaddleCinchBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHPHDew(on root: SCNNode) {
        if root.childNode(withName: "htHPHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPHDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softSaddleCinchBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHPHGrass(on root: SCNNode) {
        if root.childNode(withName: "htHPHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPHGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softSaddleCinchBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHPHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHPHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPHButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softSaddleCinchBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHPHStone(on root: SCNNode) {
        if root.childNode(withName: "htHPHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPHStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softSaddleCinchBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHPHSoil(on root: SCNNode) {
        if root.childNode(withName: "htHPHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPHSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSaddleCinchBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHPHCloth(on root: SCNNode) {
        if root.childNode(withName: "htHPHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPHCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSaddleCinchBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHPHBase(on root: SCNNode) {
        if root.childNode(withName: "htHPHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPHBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSaddleCinchBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHPHShadow(on root: SCNNode) {
        if root.childNode(withName: "htHPHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPHShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSaddleCinchBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSaddleCinchBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
