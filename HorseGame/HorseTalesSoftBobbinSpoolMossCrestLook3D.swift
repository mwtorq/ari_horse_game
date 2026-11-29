import SceneKit
import UIKit

/// Soft HT SoftBobbinSpoolMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBobbinSpoolMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKEHBlooms(on: root)
        addKEHStems(on: root)
        addKEHLeaves(on: root)
        addKEHBees(on: root)
        addKEHDew(on: root)
        addKEHGrass(on: root)
        addKEHButterfly(on: root)
        addKEHStone(on: root)
        addKEHSoil(on: root)
        addKEHCloth(on: root)
        addKEHBase(on: root)
        addKEHShadow(on: root)
        polishSoftBobbinSpoolMossCrestMaterials(on: root)
    }

    private static func addKEHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKEHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEHBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBobbinSpoolMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKEHStems(on root: SCNNode) {
        if root.childNode(withName: "htKEHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEHStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBobbinSpoolMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKEHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKEHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEHLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBobbinSpoolMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKEHBees(on root: SCNNode) {
        if root.childNode(withName: "htKEHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEHBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBobbinSpoolMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKEHDew(on root: SCNNode) {
        if root.childNode(withName: "htKEHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEHDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBobbinSpoolMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKEHGrass(on root: SCNNode) {
        if root.childNode(withName: "htKEHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEHGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBobbinSpoolMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKEHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKEHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEHButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBobbinSpoolMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKEHStone(on root: SCNNode) {
        if root.childNode(withName: "htKEHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEHStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBobbinSpoolMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKEHSoil(on root: SCNNode) {
        if root.childNode(withName: "htKEHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEHSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBobbinSpoolMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKEHCloth(on root: SCNNode) {
        if root.childNode(withName: "htKEHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEHCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBobbinSpoolMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKEHBase(on root: SCNNode) {
        if root.childNode(withName: "htKEHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEHBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBobbinSpoolMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKEHShadow(on root: SCNNode) {
        if root.childNode(withName: "htKEHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEHShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBobbinSpoolMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBobbinSpoolMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
