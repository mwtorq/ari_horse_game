import SceneKit
import UIKit

/// Soft HT SoftDinosaurBoneMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDinosaurBoneMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addWmjBlooms(on: root)
        addWmjStems(on: root)
        addWmjLeaves(on: root)
        addWmjBees(on: root)
        addWmjDew(on: root)
        addWmjGrass(on: root)
        addWmjButterfly(on: root)
        addWmjStone(on: root)
        addWmjSoil(on: root)
        addWmjCloth(on: root)
        addWmjBase(on: root)
        addWmjShadow(on: root)
        polishSoftDinosaurBoneMossCrestMaterials(on: root)
    }

    private static func addWmjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWmjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmjBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softDinosaurBoneMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWmjStems(on root: SCNNode) {
        if root.childNode(withName: "htWmjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmjStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softDinosaurBoneMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWmjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWmjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmjLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softDinosaurBoneMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWmjBees(on root: SCNNode) {
        if root.childNode(withName: "htWmjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmjBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softDinosaurBoneMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWmjDew(on root: SCNNode) {
        if root.childNode(withName: "htWmjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmjDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softDinosaurBoneMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWmjGrass(on root: SCNNode) {
        if root.childNode(withName: "htWmjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmjGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softDinosaurBoneMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWmjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWmjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmjButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softDinosaurBoneMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWmjStone(on root: SCNNode) {
        if root.childNode(withName: "htWmjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmjStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softDinosaurBoneMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWmjSoil(on root: SCNNode) {
        if root.childNode(withName: "htWmjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmjSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDinosaurBoneMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWmjCloth(on root: SCNNode) {
        if root.childNode(withName: "htWmjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmjCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDinosaurBoneMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWmjBase(on root: SCNNode) {
        if root.childNode(withName: "htWmjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmjBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDinosaurBoneMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWmjShadow(on root: SCNNode) {
        if root.childNode(withName: "htWmjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmjShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDinosaurBoneMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDinosaurBoneMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
