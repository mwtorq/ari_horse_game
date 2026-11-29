import SceneKit
import UIKit

/// Soft HT SoftCornMazeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCornMazeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addRpjBlooms(on: root)
        addRpjStems(on: root)
        addRpjLeaves(on: root)
        addRpjBees(on: root)
        addRpjDew(on: root)
        addRpjGrass(on: root)
        addRpjButterfly(on: root)
        addRpjStone(on: root)
        addRpjSoil(on: root)
        addRpjCloth(on: root)
        addRpjBase(on: root)
        addRpjShadow(on: root)
        polishSoftCornMazeMossCrestMaterials(on: root)
    }

    private static func addRpjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRpjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRpjBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCornMazeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRpjStems(on root: SCNNode) {
        if root.childNode(withName: "htRpjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRpjStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCornMazeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRpjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRpjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRpjLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCornMazeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRpjBees(on root: SCNNode) {
        if root.childNode(withName: "htRpjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRpjBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCornMazeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRpjDew(on root: SCNNode) {
        if root.childNode(withName: "htRpjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRpjDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCornMazeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRpjGrass(on root: SCNNode) {
        if root.childNode(withName: "htRpjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRpjGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCornMazeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRpjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRpjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRpjButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCornMazeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRpjStone(on root: SCNNode) {
        if root.childNode(withName: "htRpjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRpjStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCornMazeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRpjSoil(on root: SCNNode) {
        if root.childNode(withName: "htRpjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRpjSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCornMazeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRpjCloth(on root: SCNNode) {
        if root.childNode(withName: "htRpjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRpjCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCornMazeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRpjBase(on root: SCNNode) {
        if root.childNode(withName: "htRpjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRpjBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCornMazeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRpjShadow(on root: SCNNode) {
        if root.childNode(withName: "htRpjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRpjShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCornMazeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCornMazeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
