import SceneKit
import UIKit

/// Soft HT SoftGastroscopeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGastroscopeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGGZBlooms(on: root)
        addGGZStems(on: root)
        addGGZLeaves(on: root)
        addGGZBees(on: root)
        addGGZDew(on: root)
        addGGZGrass(on: root)
        addGGZButterfly(on: root)
        addGGZStone(on: root)
        addGGZSoil(on: root)
        addGGZCloth(on: root)
        addGGZBase(on: root)
        addGGZShadow(on: root)
        polishSoftGastroscopeBarnMossCrestMaterials(on: root)
    }

    private static func addGGZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGGZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGZBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softGastroscopeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGGZStems(on root: SCNNode) {
        if root.childNode(withName: "htGGZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGZStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softGastroscopeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGGZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGGZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGZLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softGastroscopeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGGZBees(on root: SCNNode) {
        if root.childNode(withName: "htGGZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGZBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softGastroscopeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGGZDew(on root: SCNNode) {
        if root.childNode(withName: "htGGZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGZDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softGastroscopeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGGZGrass(on root: SCNNode) {
        if root.childNode(withName: "htGGZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGZGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softGastroscopeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGGZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGGZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGZButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softGastroscopeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGGZStone(on root: SCNNode) {
        if root.childNode(withName: "htGGZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGZStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softGastroscopeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGGZSoil(on root: SCNNode) {
        if root.childNode(withName: "htGGZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGZSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGastroscopeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGGZCloth(on root: SCNNode) {
        if root.childNode(withName: "htGGZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGZCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGastroscopeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGGZBase(on root: SCNNode) {
        if root.childNode(withName: "htGGZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGZBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGastroscopeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGGZShadow(on root: SCNNode) {
        if root.childNode(withName: "htGGZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGZShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGastroscopeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGastroscopeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
