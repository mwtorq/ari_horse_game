import SceneKit
import UIKit

/// Soft HT SoftPasqueflowerCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPasqueflowerCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPqcBlooms(on: root)
        addPqcStems(on: root)
        addPqcLeaves(on: root)
        addPqcBees(on: root)
        addPqcDew(on: root)
        addPqcGrass(on: root)
        addPqcButterfly(on: root)
        addPqcStone(on: root)
        addPqcSoil(on: root)
        addPqcCloth(on: root)
        addPqcBase(on: root)
        addPqcShadow(on: root)
        polishSoftPasqueflowerCrestMaterials(on: root)
    }

    private static func addPqcBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPqcBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqcBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softPasqueflowerCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPqcStems(on root: SCNNode) {
        if root.childNode(withName: "htPqcStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqcStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softPasqueflowerCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPqcLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPqcLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqcLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softPasqueflowerCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPqcBees(on root: SCNNode) {
        if root.childNode(withName: "htPqcBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqcBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softPasqueflowerCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPqcDew(on root: SCNNode) {
        if root.childNode(withName: "htPqcDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqcDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softPasqueflowerCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPqcGrass(on root: SCNNode) {
        if root.childNode(withName: "htPqcGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqcGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softPasqueflowerCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPqcButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPqcButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqcButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softPasqueflowerCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPqcStone(on root: SCNNode) {
        if root.childNode(withName: "htPqcStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqcStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softPasqueflowerCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPqcSoil(on root: SCNNode) {
        if root.childNode(withName: "htPqcSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqcSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPasqueflowerCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPqcCloth(on root: SCNNode) {
        if root.childNode(withName: "htPqcCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqcCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPasqueflowerCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPqcBase(on root: SCNNode) {
        if root.childNode(withName: "htPqcBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqcBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPasqueflowerCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPqcShadow(on root: SCNNode) {
        if root.childNode(withName: "htPqcShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqcShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPasqueflowerCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPasqueflowerCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
