import SceneKit
import UIKit

/// Soft HT SoftSquareStockMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSquareStockMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCEEBlooms(on: root)
        addCEEStems(on: root)
        addCEELeaves(on: root)
        addCEEBees(on: root)
        addCEEDew(on: root)
        addCEEGrass(on: root)
        addCEEButterfly(on: root)
        addCEEStone(on: root)
        addCEESoil(on: root)
        addCEECloth(on: root)
        addCEEBase(on: root)
        addCEEShadow(on: root)
        polishSoftSquareStockMossCrestMaterials(on: root)
    }

    private static func addCEEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCEEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEEBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softSquareStockMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCEEStems(on root: SCNNode) {
        if root.childNode(withName: "htCEEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEEStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softSquareStockMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCEELeaves(on root: SCNNode) {
        if root.childNode(withName: "htCEELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEELeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softSquareStockMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCEEBees(on root: SCNNode) {
        if root.childNode(withName: "htCEEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEEBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softSquareStockMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCEEDew(on root: SCNNode) {
        if root.childNode(withName: "htCEEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEEDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softSquareStockMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCEEGrass(on root: SCNNode) {
        if root.childNode(withName: "htCEEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEEGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softSquareStockMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCEEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCEEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEEButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softSquareStockMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCEEStone(on root: SCNNode) {
        if root.childNode(withName: "htCEEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEEStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softSquareStockMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCEESoil(on root: SCNNode) {
        if root.childNode(withName: "htCEESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEESoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSquareStockMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCEECloth(on root: SCNNode) {
        if root.childNode(withName: "htCEECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEECloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSquareStockMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCEEBase(on root: SCNNode) {
        if root.childNode(withName: "htCEEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEEBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSquareStockMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCEEShadow(on root: SCNNode) {
        if root.childNode(withName: "htCEEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEEShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSquareStockMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSquareStockMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
