import SceneKit
import UIKit

/// Soft HT SoftBarShoeSetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarShoeSetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCGHBlooms(on: root)
        addCGHStems(on: root)
        addCGHLeaves(on: root)
        addCGHBees(on: root)
        addCGHDew(on: root)
        addCGHGrass(on: root)
        addCGHButterfly(on: root)
        addCGHStone(on: root)
        addCGHSoil(on: root)
        addCGHCloth(on: root)
        addCGHBase(on: root)
        addCGHShadow(on: root)
        polishSoftBarShoeSetMossCrestMaterials(on: root)
    }

    private static func addCGHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCGHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGHBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarShoeSetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCGHStems(on root: SCNNode) {
        if root.childNode(withName: "htCGHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGHStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarShoeSetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCGHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCGHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGHLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarShoeSetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCGHBees(on root: SCNNode) {
        if root.childNode(withName: "htCGHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGHBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarShoeSetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCGHDew(on root: SCNNode) {
        if root.childNode(withName: "htCGHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGHDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarShoeSetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCGHGrass(on root: SCNNode) {
        if root.childNode(withName: "htCGHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGHGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarShoeSetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCGHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCGHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGHButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarShoeSetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCGHStone(on root: SCNNode) {
        if root.childNode(withName: "htCGHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGHStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarShoeSetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCGHSoil(on root: SCNNode) {
        if root.childNode(withName: "htCGHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGHSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBarShoeSetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCGHCloth(on root: SCNNode) {
        if root.childNode(withName: "htCGHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGHCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBarShoeSetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCGHBase(on root: SCNNode) {
        if root.childNode(withName: "htCGHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGHBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBarShoeSetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCGHShadow(on root: SCNNode) {
        if root.childNode(withName: "htCGHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGHShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBarShoeSetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarShoeSetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
