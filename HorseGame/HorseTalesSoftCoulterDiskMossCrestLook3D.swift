import SceneKit
import UIKit

/// Soft HT SoftCoulterDiskMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCoulterDiskMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCAHBlooms(on: root)
        addCAHStems(on: root)
        addCAHLeaves(on: root)
        addCAHBees(on: root)
        addCAHDew(on: root)
        addCAHGrass(on: root)
        addCAHButterfly(on: root)
        addCAHStone(on: root)
        addCAHSoil(on: root)
        addCAHCloth(on: root)
        addCAHBase(on: root)
        addCAHShadow(on: root)
        polishSoftCoulterDiskMossCrestMaterials(on: root)
    }

    private static func addCAHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCAHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAHBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softCoulterDiskMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCAHStems(on root: SCNNode) {
        if root.childNode(withName: "htCAHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAHStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softCoulterDiskMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCAHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCAHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAHLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softCoulterDiskMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCAHBees(on root: SCNNode) {
        if root.childNode(withName: "htCAHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAHBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softCoulterDiskMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCAHDew(on root: SCNNode) {
        if root.childNode(withName: "htCAHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAHDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softCoulterDiskMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCAHGrass(on root: SCNNode) {
        if root.childNode(withName: "htCAHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAHGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softCoulterDiskMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCAHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCAHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAHButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softCoulterDiskMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCAHStone(on root: SCNNode) {
        if root.childNode(withName: "htCAHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAHStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softCoulterDiskMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCAHSoil(on root: SCNNode) {
        if root.childNode(withName: "htCAHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAHSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCoulterDiskMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCAHCloth(on root: SCNNode) {
        if root.childNode(withName: "htCAHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAHCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCoulterDiskMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCAHBase(on root: SCNNode) {
        if root.childNode(withName: "htCAHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAHBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCoulterDiskMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCAHShadow(on root: SCNNode) {
        if root.childNode(withName: "htCAHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAHShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCoulterDiskMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCoulterDiskMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
