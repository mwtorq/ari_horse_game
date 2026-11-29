import SceneKit
import UIKit

/// Soft HT SoftGrebeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGrebeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKauBlooms(on: root)
        addKauStems(on: root)
        addKauLeaves(on: root)
        addKauBees(on: root)
        addKauDew(on: root)
        addKauGrass(on: root)
        addKauButterfly(on: root)
        addKauStone(on: root)
        addKauSoil(on: root)
        addKauCloth(on: root)
        addKauBase(on: root)
        addKauShadow(on: root)
        polishSoftGrebeMossCrestMaterials(on: root)
    }

    private static func addKauBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKauBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKauBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softGrebeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKauStems(on root: SCNNode) {
        if root.childNode(withName: "htKauStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKauStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softGrebeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKauLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKauLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKauLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softGrebeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKauBees(on root: SCNNode) {
        if root.childNode(withName: "htKauBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKauBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softGrebeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKauDew(on root: SCNNode) {
        if root.childNode(withName: "htKauDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKauDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softGrebeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKauGrass(on root: SCNNode) {
        if root.childNode(withName: "htKauGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKauGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softGrebeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKauButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKauButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKauButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softGrebeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKauStone(on root: SCNNode) {
        if root.childNode(withName: "htKauStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKauStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softGrebeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKauSoil(on root: SCNNode) {
        if root.childNode(withName: "htKauSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKauSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGrebeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKauCloth(on root: SCNNode) {
        if root.childNode(withName: "htKauCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKauCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGrebeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKauBase(on root: SCNNode) {
        if root.childNode(withName: "htKauBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKauBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGrebeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKauShadow(on root: SCNNode) {
        if root.childNode(withName: "htKauShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKauShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGrebeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGrebeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
