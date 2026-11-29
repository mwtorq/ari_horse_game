import SceneKit
import UIKit

/// Soft HT SoftPurpleHullMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPurpleHullMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addABSBlooms(on: root)
        addABSStems(on: root)
        addABSLeaves(on: root)
        addABSBees(on: root)
        addABSDew(on: root)
        addABSGrass(on: root)
        addABSButterfly(on: root)
        addABSStone(on: root)
        addABSSoil(on: root)
        addABSCloth(on: root)
        addABSBase(on: root)
        addABSShadow(on: root)
        polishSoftPurpleHullMossCrestMaterials(on: root)
    }

    private static func addABSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htABSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABSBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softPurpleHullMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addABSStems(on root: SCNNode) {
        if root.childNode(withName: "htABSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABSStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softPurpleHullMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addABSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htABSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABSLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softPurpleHullMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addABSBees(on root: SCNNode) {
        if root.childNode(withName: "htABSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABSBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softPurpleHullMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addABSDew(on root: SCNNode) {
        if root.childNode(withName: "htABSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABSDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softPurpleHullMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addABSGrass(on root: SCNNode) {
        if root.childNode(withName: "htABSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABSGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softPurpleHullMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addABSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htABSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABSButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softPurpleHullMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addABSStone(on root: SCNNode) {
        if root.childNode(withName: "htABSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABSStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softPurpleHullMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addABSSoil(on root: SCNNode) {
        if root.childNode(withName: "htABSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABSSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPurpleHullMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addABSCloth(on root: SCNNode) {
        if root.childNode(withName: "htABSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABSCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPurpleHullMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addABSBase(on root: SCNNode) {
        if root.childNode(withName: "htABSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABSBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPurpleHullMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addABSShadow(on root: SCNNode) {
        if root.childNode(withName: "htABSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABSShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPurpleHullMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPurpleHullMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
