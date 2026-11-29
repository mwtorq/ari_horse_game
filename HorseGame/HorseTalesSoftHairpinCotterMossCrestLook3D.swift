import SceneKit
import UIKit

/// Soft HT SoftHairpinCotterMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHairpinCotterMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCQEBlooms(on: root)
        addCQEStems(on: root)
        addCQELeaves(on: root)
        addCQEBees(on: root)
        addCQEDew(on: root)
        addCQEGrass(on: root)
        addCQEButterfly(on: root)
        addCQEStone(on: root)
        addCQESoil(on: root)
        addCQECloth(on: root)
        addCQEBase(on: root)
        addCQEShadow(on: root)
        polishSoftHairpinCotterMossCrestMaterials(on: root)
    }

    private static func addCQEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCQEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQEBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softHairpinCotterMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCQEStems(on root: SCNNode) {
        if root.childNode(withName: "htCQEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQEStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softHairpinCotterMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCQELeaves(on root: SCNNode) {
        if root.childNode(withName: "htCQELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQELeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softHairpinCotterMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCQEBees(on root: SCNNode) {
        if root.childNode(withName: "htCQEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQEBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softHairpinCotterMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCQEDew(on root: SCNNode) {
        if root.childNode(withName: "htCQEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQEDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softHairpinCotterMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCQEGrass(on root: SCNNode) {
        if root.childNode(withName: "htCQEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQEGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softHairpinCotterMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCQEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCQEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQEButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softHairpinCotterMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCQEStone(on root: SCNNode) {
        if root.childNode(withName: "htCQEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQEStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softHairpinCotterMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCQESoil(on root: SCNNode) {
        if root.childNode(withName: "htCQESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQESoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHairpinCotterMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCQECloth(on root: SCNNode) {
        if root.childNode(withName: "htCQECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQECloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHairpinCotterMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCQEBase(on root: SCNNode) {
        if root.childNode(withName: "htCQEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQEBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHairpinCotterMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCQEShadow(on root: SCNNode) {
        if root.childNode(withName: "htCQEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQEShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHairpinCotterMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHairpinCotterMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
