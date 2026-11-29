import SceneKit
import UIKit

/// Soft HT SoftBuckleDryBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBuckleDryBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKPHBlooms(on: root)
        addKPHStems(on: root)
        addKPHLeaves(on: root)
        addKPHBees(on: root)
        addKPHDew(on: root)
        addKPHGrass(on: root)
        addKPHButterfly(on: root)
        addKPHStone(on: root)
        addKPHSoil(on: root)
        addKPHCloth(on: root)
        addKPHBase(on: root)
        addKPHShadow(on: root)
        polishSoftBuckleDryBarnMossCrestMaterials(on: root)
    }

    private static func addKPHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKPHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPHBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBuckleDryBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKPHStems(on root: SCNNode) {
        if root.childNode(withName: "htKPHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPHStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBuckleDryBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKPHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKPHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPHLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBuckleDryBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKPHBees(on root: SCNNode) {
        if root.childNode(withName: "htKPHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPHBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBuckleDryBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKPHDew(on root: SCNNode) {
        if root.childNode(withName: "htKPHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPHDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBuckleDryBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKPHGrass(on root: SCNNode) {
        if root.childNode(withName: "htKPHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPHGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBuckleDryBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKPHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKPHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPHButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBuckleDryBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKPHStone(on root: SCNNode) {
        if root.childNode(withName: "htKPHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPHStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBuckleDryBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKPHSoil(on root: SCNNode) {
        if root.childNode(withName: "htKPHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPHSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBuckleDryBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKPHCloth(on root: SCNNode) {
        if root.childNode(withName: "htKPHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPHCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBuckleDryBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKPHBase(on root: SCNNode) {
        if root.childNode(withName: "htKPHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPHBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBuckleDryBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKPHShadow(on root: SCNNode) {
        if root.childNode(withName: "htKPHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPHShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBuckleDryBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBuckleDryBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
