import SceneKit
import UIKit

/// Soft HT SoftPastureHingeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPastureHingeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGZBBlooms(on: root)
        addGZBStems(on: root)
        addGZBLeaves(on: root)
        addGZBBees(on: root)
        addGZBDew(on: root)
        addGZBGrass(on: root)
        addGZBButterfly(on: root)
        addGZBStone(on: root)
        addGZBSoil(on: root)
        addGZBCloth(on: root)
        addGZBBase(on: root)
        addGZBShadow(on: root)
        polishSoftPastureHingeBarnMossCrestMaterials(on: root)
    }

    private static func addGZBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGZBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZBBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softPastureHingeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGZBStems(on root: SCNNode) {
        if root.childNode(withName: "htGZBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZBStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softPastureHingeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGZBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGZBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZBLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softPastureHingeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGZBBees(on root: SCNNode) {
        if root.childNode(withName: "htGZBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZBBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softPastureHingeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGZBDew(on root: SCNNode) {
        if root.childNode(withName: "htGZBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZBDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softPastureHingeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGZBGrass(on root: SCNNode) {
        if root.childNode(withName: "htGZBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZBGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softPastureHingeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGZBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGZBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZBButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softPastureHingeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGZBStone(on root: SCNNode) {
        if root.childNode(withName: "htGZBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZBStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softPastureHingeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGZBSoil(on root: SCNNode) {
        if root.childNode(withName: "htGZBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZBSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPastureHingeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGZBCloth(on root: SCNNode) {
        if root.childNode(withName: "htGZBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZBCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPastureHingeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGZBBase(on root: SCNNode) {
        if root.childNode(withName: "htGZBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZBBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPastureHingeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGZBShadow(on root: SCNNode) {
        if root.childNode(withName: "htGZBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZBShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPastureHingeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPastureHingeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
