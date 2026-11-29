import SceneKit
import UIKit

/// Soft HT SoftChiliCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChiliCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addChnBlooms(on: root)
        addChnStems(on: root)
        addChnLeaves(on: root)
        addChnBees(on: root)
        addChnDew(on: root)
        addChnGrass(on: root)
        addChnButterfly(on: root)
        addChnStone(on: root)
        addChnSoil(on: root)
        addChnCloth(on: root)
        addChnBase(on: root)
        addChnShadow(on: root)
        polishSoftChiliCrestMaterials(on: root)
    }

    private static func addChnBlooms(on root: SCNNode) {
        if root.childNode(withName: "htChnBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChnBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softChiliCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addChnStems(on root: SCNNode) {
        if root.childNode(withName: "htChnStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChnStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softChiliCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addChnLeaves(on root: SCNNode) {
        if root.childNode(withName: "htChnLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChnLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softChiliCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addChnBees(on root: SCNNode) {
        if root.childNode(withName: "htChnBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChnBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softChiliCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addChnDew(on root: SCNNode) {
        if root.childNode(withName: "htChnDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChnDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softChiliCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addChnGrass(on root: SCNNode) {
        if root.childNode(withName: "htChnGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChnGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softChiliCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addChnButterfly(on root: SCNNode) {
        if root.childNode(withName: "htChnButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChnButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softChiliCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addChnStone(on root: SCNNode) {
        if root.childNode(withName: "htChnStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChnStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softChiliCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addChnSoil(on root: SCNNode) {
        if root.childNode(withName: "htChnSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChnSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softChiliCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addChnCloth(on root: SCNNode) {
        if root.childNode(withName: "htChnCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChnCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softChiliCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addChnBase(on root: SCNNode) {
        if root.childNode(withName: "htChnBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChnBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softChiliCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addChnShadow(on root: SCNNode) {
        if root.childNode(withName: "htChnShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChnShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softChiliCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChiliCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
