import SceneKit
import UIKit

/// Soft HT SoftFenceRailBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFenceRailBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGVHBlooms(on: root)
        addGVHStems(on: root)
        addGVHLeaves(on: root)
        addGVHBees(on: root)
        addGVHDew(on: root)
        addGVHGrass(on: root)
        addGVHButterfly(on: root)
        addGVHStone(on: root)
        addGVHSoil(on: root)
        addGVHCloth(on: root)
        addGVHBase(on: root)
        addGVHShadow(on: root)
        polishSoftFenceRailBarnMossCrestMaterials(on: root)
    }

    private static func addGVHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGVHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVHBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softFenceRailBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGVHStems(on root: SCNNode) {
        if root.childNode(withName: "htGVHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVHStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softFenceRailBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGVHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGVHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVHLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softFenceRailBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGVHBees(on root: SCNNode) {
        if root.childNode(withName: "htGVHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVHBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softFenceRailBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGVHDew(on root: SCNNode) {
        if root.childNode(withName: "htGVHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVHDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softFenceRailBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGVHGrass(on root: SCNNode) {
        if root.childNode(withName: "htGVHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVHGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softFenceRailBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGVHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGVHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVHButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softFenceRailBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGVHStone(on root: SCNNode) {
        if root.childNode(withName: "htGVHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVHStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softFenceRailBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGVHSoil(on root: SCNNode) {
        if root.childNode(withName: "htGVHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVHSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFenceRailBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGVHCloth(on root: SCNNode) {
        if root.childNode(withName: "htGVHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVHCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFenceRailBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGVHBase(on root: SCNNode) {
        if root.childNode(withName: "htGVHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVHBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFenceRailBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGVHShadow(on root: SCNNode) {
        if root.childNode(withName: "htGVHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVHShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFenceRailBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFenceRailBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
