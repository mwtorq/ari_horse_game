import SceneKit
import UIKit

/// Soft HT SoftRimEdgeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRimEdgeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKHZBlooms(on: root)
        addKHZStems(on: root)
        addKHZLeaves(on: root)
        addKHZBees(on: root)
        addKHZDew(on: root)
        addKHZGrass(on: root)
        addKHZButterfly(on: root)
        addKHZStone(on: root)
        addKHZSoil(on: root)
        addKHZCloth(on: root)
        addKHZBase(on: root)
        addKHZShadow(on: root)
        polishSoftRimEdgeBarnMossCrestMaterials(on: root)
    }

    private static func addKHZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKHZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHZBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softRimEdgeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKHZStems(on root: SCNNode) {
        if root.childNode(withName: "htKHZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHZStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softRimEdgeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKHZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKHZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHZLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softRimEdgeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKHZBees(on root: SCNNode) {
        if root.childNode(withName: "htKHZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHZBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softRimEdgeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKHZDew(on root: SCNNode) {
        if root.childNode(withName: "htKHZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHZDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softRimEdgeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKHZGrass(on root: SCNNode) {
        if root.childNode(withName: "htKHZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHZGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softRimEdgeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKHZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKHZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHZButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softRimEdgeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKHZStone(on root: SCNNode) {
        if root.childNode(withName: "htKHZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHZStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softRimEdgeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKHZSoil(on root: SCNNode) {
        if root.childNode(withName: "htKHZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHZSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRimEdgeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKHZCloth(on root: SCNNode) {
        if root.childNode(withName: "htKHZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHZCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRimEdgeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKHZBase(on root: SCNNode) {
        if root.childNode(withName: "htKHZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHZBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRimEdgeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKHZShadow(on root: SCNNode) {
        if root.childNode(withName: "htKHZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHZShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRimEdgeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRimEdgeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
