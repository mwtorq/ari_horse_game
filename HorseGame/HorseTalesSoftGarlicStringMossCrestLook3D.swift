import SceneKit
import UIKit

/// Soft HT SoftGarlicStringMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGarlicStringMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMtjBlooms(on: root)
        addMtjStems(on: root)
        addMtjLeaves(on: root)
        addMtjBees(on: root)
        addMtjDew(on: root)
        addMtjGrass(on: root)
        addMtjButterfly(on: root)
        addMtjStone(on: root)
        addMtjSoil(on: root)
        addMtjCloth(on: root)
        addMtjBase(on: root)
        addMtjShadow(on: root)
        polishSoftGarlicStringMossCrestMaterials(on: root)
    }

    private static func addMtjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMtjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMtjBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softGarlicStringMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMtjStems(on root: SCNNode) {
        if root.childNode(withName: "htMtjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMtjStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softGarlicStringMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMtjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMtjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMtjLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softGarlicStringMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMtjBees(on root: SCNNode) {
        if root.childNode(withName: "htMtjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMtjBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softGarlicStringMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMtjDew(on root: SCNNode) {
        if root.childNode(withName: "htMtjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMtjDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softGarlicStringMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMtjGrass(on root: SCNNode) {
        if root.childNode(withName: "htMtjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMtjGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softGarlicStringMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMtjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMtjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMtjButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softGarlicStringMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMtjStone(on root: SCNNode) {
        if root.childNode(withName: "htMtjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMtjStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softGarlicStringMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMtjSoil(on root: SCNNode) {
        if root.childNode(withName: "htMtjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMtjSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGarlicStringMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMtjCloth(on root: SCNNode) {
        if root.childNode(withName: "htMtjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMtjCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGarlicStringMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMtjBase(on root: SCNNode) {
        if root.childNode(withName: "htMtjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMtjBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGarlicStringMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMtjShadow(on root: SCNNode) {
        if root.childNode(withName: "htMtjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMtjShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGarlicStringMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGarlicStringMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
