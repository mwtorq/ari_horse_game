import SceneKit
import UIKit

/// Soft HT SoftCanyonWheatCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCanyonWheatCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCnwBlooms(on: root)
        addCnwStems(on: root)
        addCnwLeaves(on: root)
        addCnwBees(on: root)
        addCnwDew(on: root)
        addCnwGrass(on: root)
        addCnwButterfly(on: root)
        addCnwStone(on: root)
        addCnwSoil(on: root)
        addCnwCloth(on: root)
        addCnwBase(on: root)
        addCnwShadow(on: root)
        polishSoftCanyonWheatCrestMaterials(on: root)
    }

    private static func addCnwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCnwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnwBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCanyonWheatCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCnwStems(on root: SCNNode) {
        if root.childNode(withName: "htCnwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnwStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCanyonWheatCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCnwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCnwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnwLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCanyonWheatCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCnwBees(on root: SCNNode) {
        if root.childNode(withName: "htCnwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnwBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCanyonWheatCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCnwDew(on root: SCNNode) {
        if root.childNode(withName: "htCnwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnwDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCanyonWheatCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCnwGrass(on root: SCNNode) {
        if root.childNode(withName: "htCnwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnwGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCanyonWheatCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCnwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCnwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnwButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCanyonWheatCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCnwStone(on root: SCNNode) {
        if root.childNode(withName: "htCnwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnwStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCanyonWheatCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCnwSoil(on root: SCNNode) {
        if root.childNode(withName: "htCnwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnwSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCanyonWheatCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCnwCloth(on root: SCNNode) {
        if root.childNode(withName: "htCnwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnwCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCanyonWheatCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCnwBase(on root: SCNNode) {
        if root.childNode(withName: "htCnwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnwBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCanyonWheatCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCnwShadow(on root: SCNNode) {
        if root.childNode(withName: "htCnwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnwShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCanyonWheatCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCanyonWheatCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
